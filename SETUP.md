# TDEMY - Setup & Getting Started Guide

## ✅ What Has Been Completed

Your TDEMY Flutter LMS application is now **fully scaffolded** with:

### Core Infrastructure
- ✅ Complete Flutter project structure
- ✅ All dependencies in pubspec.yaml (Dart 3.0+, Flutter 3.3+)
- ✅ Theme system with colors, dimensions, typography
- ✅ App navigation with GoRouter and auth guards
- ✅ Error handling with custom AppException
- ✅ Local storage (secure + preferences)

### Data Layer
- ✅ 7 typed data models (User, Course, Section, Lesson, Enrollment, Certificate, DashboardStats)
- ✅ 6 API services (Auth, Course, Enrollment, Certificate, User, AdminDashboard)
- ✅ Dio HTTP client with interceptors
- ✅ Form validators and date formatting

### State Management
- ✅ 6 ChangeNotifier providers for reactive updates
- ✅ Pagination support for lists
- ✅ Error state management
- ✅ Loading state handling
- ✅ Optimistic UI updates

### UI Components
- ✅ 7 reusable common widgets (Button, TextField, Badge, Empty/Error states, Shimmer)
- ✅ 3 student-specific widgets
- ✅ 3 admin-specific widgets
- ✅ Consistent design system implementation

### Screens (19 Total)
- ✅ Splash Screen (animated)
- ✅ Landing Screen (feature cards)
- ✅ Login Screen (with validation)
- ✅ Register Screen (with validation)
- ✅ Course List Screen (with shimmer loading)
- ⚙️ 14 additional screens as functional stubs

---

## 🚀 Next Steps - Getting Started Now

### Step 1: Install Dependencies (2 minutes)
```bash
cd d:/UJICOBA/TDEMY
flutter pub get
```

### Step 2: Configure API (1 minute)

Edit `lib/core/constants/api_endpoints.dart`:

```dart
// Line 14 - Replace YOUR_API_BASE_URL_HERE with:

// For Android Emulator:
static const String baseUrl = 'http://10.0.2.2:8080/api/v1';

// For iOS Simulator:
static const String baseUrl = 'http://localhost:8080/api/v1';

// For Production:
static const String baseUrl = 'https://api.yourserver.com/api/v1';
```

### Step 3: Run the App (1 minute)
```bash
flutter run
```

The app will launch with:
- 🎨 Splash screen (2-second animation)
- 📱 Landing screen with navigation buttons
- ✅ Working login/register flows
- 🔒 Authentication guards active
- 📊 Ready for API integration

---

## 📋 Implementation Roadmap

### Phase 1: Test Authentication (Today)
- [ ] Run app and see splash screen
- [ ] Navigate to Login screen
- [ ] Try Login button (will show error - expected, no backend yet)
- [ ] Register new account
- [ ] Verify form validation works

### Phase 2: Connect Backend (Week 1)
- [ ] Set up your backend API with endpoints in `api_endpoints.dart`
- [ ] Test login/register with real credentials
- [ ] Verify tokens are stored in LocalStorage
- [ ] Check that authentication guard redirects work

### Phase 3: Implement Core Screens (Week 2)
**Priority 1** (Essential):
1. Course List Screen - Display available courses
2. Course Detail Screen - Show course information
3. Home Screen - Student dashboard
4. My Learning Screen - Show enrolled courses

**Priority 2** (Important):
5. Lesson Player Screen - Video streaming
6. Certificate Screen - Show earned certificates
7. Admin Dashboard - Statistics

**Priority 3** (Nice to have):
8. Profile Screen
9. Subscription Screen
10. User Management (Admin)
11. Course Management (Admin)

### Phase 4: Polish & Test (Week 3-4)
- [ ] Implement all screen UIs
- [ ] Add offline functionality
- [ ] Full end-to-end testing
- [ ] Performance optimization

---

## 💡 Recommended Implementation Strategy

### For Each Screen:

1. **Start with the screen file** (already exists)
2. **Use the existing provider** (already created)
3. **Add UI components** using existing widgets
4. **Test with mock data** before connecting API

**Example - Implementing Course List Screen:**

```dart
// Already done:
// ✅ CourseProvider exists with fetchCourses()
// ✅ CourseListScreen.dart has basic structure
// ✅ shimmer_card.dart, empty_state_widget.dart, etc. exist

// Next - Add actual UI:
// 1. Design the course card layout
// 2. Use: Consumer<CourseProvider>(builder: ...)
// 3. Show: shimmer while loading, error on fail, list on success
// 4. Test with mock data
// 5. Connect to API when backend is ready
```

---

## 🔧 Code Organization Reference

### Where to Add New Features:

| Feature | Location | Example |
|---------|----------|---------|
| New API endpoint | `lib/core/constants/api_endpoints.dart` | `static const String reports = '/reports';` |
| API service method | `lib/data/services/*.dart` | `Future<List<Report>> getReports()` |
| Provider logic | `lib/providers/*.dart` | `Future<void> loadReports()` |
| Screen UI | `lib/presentation/screens/*/*.dart` | New screen component |
| Reusable widget | `lib/presentation/widgets/common/` | `custom_card.dart` |
| Color/Dimension | `lib/core/theme/*.dart` | Add to AppColors class |
| String constant | `lib/core/constants/app_strings.dart` | `static const String reportTitle = 'Reports';` |

---

## ✨ Key Features Already Implemented

### Authentication Flow
```
User Input → Form Validation → AuthProvider.login()
                                      ↓
                              API Call (AuthService)
                                      ↓
                              Token Stored (Secure)
                                      ↓
                              Navigate to Home/Admin
```

### Course Loading Flow
```
Screen Opens → CourseProvider.fetchCourses()
                      ↓
              Show Shimmer (Loading)
                      ↓
              API Call (CourseService)
                      ↓
              Data Parsed → CourseModel
                      ↓
              Display List / Empty / Error
```

### Widget Reusability
- Use `AppButton` for all buttons (primary, outlined, danger, ghost variants)
- Use `AppTextField` for all text inputs (built-in validation)
- Use `StatusBadge` for status indicators
- Use `EmptyStateWidget` for empty lists
- Use `ErrorStateWidget` for failed loads

---

## 🐛 Debugging Tips

### If Screen Shows Nothing
1. Check if provider is registered in main.dart
2. Verify route exists in app_router.dart
3. Check console for error messages

### If Provider Data is NULL
1. Ensure initState calls `context.read<Provider>().loadData()`
2. Verify notifyListeners() is called after data update
3. Check API response is mapped correctly to model

### If API Calls Fail
1. Verify baseUrl in api_endpoints.dart
2. Check network connectivity
3. Look at AppException message
4. Enable Dio logging for detailed requests

---

## 📱 App Structure at a Glance

```
┌─────────────────────────────┐
│     User Interface          │
│ (19 Screens + Widgets)      │
├─────────────────────────────┤
│  Providers                  │
│ (6 ChangeNotifier classes)  │
├─────────────────────────────┤
│  Services                   │
│ (API calls + local storage) │
├─────────────────────────────┤
│  Models                     │
│ (Typed data classes)        │
├─────────────────────────────┤
│  API Service (Dio)          │
│ (HTTP + Token management)   │
└─────────────────────────────┘
```

---

## 🎨 Design System Quick Reference

### Colors
```dart
AppColors.primary         // #CC1B1B (Red) - Main brand color
AppColors.primaryDark     // #1A1A2E (Navy) - Dark variant
AppColors.primaryLight    // #FFEBEB (Light Red) - Light variant
AppColors.success         // #10B981 (Green) - Success indicator
AppColors.danger          // #EF4444 (Red) - Error/Delete
AppColors.warning         // #F59E0B (Orange) - Warning
AppColors.info            // #1D4ED8 (Blue) - Information
```

### Spacing
```dart
AppDimens.paddingXS       // 4dp  - Micro spacing
AppDimens.paddingS        // 8dp  - Small
AppDimens.paddingM        // 12dp - Medium
AppDimens.paddingL        // 16dp - Large (most common)
AppDimens.paddingXL       // 20dp - Extra large
AppDimens.paddingXXL      // 24dp - Section padding
```

### Component Sizes
```dart
AppDimens.buttonHeight    // 48dp
AppDimens.inputHeight     // 52dp
AppDimens.appBarHeight    // 56dp
```

---

## 🚨 Important Rules to Follow

1. ✅ **Always use const constructors** - Reduces rebuilds
2. ✅ **Never hardcode strings** - Use AppStrings class
3. ✅ **Never hardcode colors** - Use AppColors class
4. ✅ **Never hardcode sizes** - Use AppDimens class
5. ✅ **Always dispose controllers** - In dispose() method
6. ✅ **Always wrap API calls** - In try/catch with AppException
7. ✅ **Always validate forms** - Before submission
8. ✅ **Always show loading states** - During async operations
9. ✅ **Always handle empty states** - When no data
10. ✅ **Always show errors clearly** - To users

---

## 📚 File Structure Cheat Sheet

### Add New Department/Module:

1. **Create Model** → `lib/data/models/department_model.dart`
2. **Create Service** → `lib/data/services/department_service.dart`
3. **Create Provider** → `lib/providers/department_provider.dart`
4. **Create Screen** → `lib/presentation/screens/student/department_screen.dart`
5. **Register Provider** → `main.dart` MultiProvider list
6. **Add Route** → `lib/core/router/app_router.dart`
7. **Create Widgets** → `lib/presentation/widgets/` (as needed)

---

## 🎯 Success Checklist

- [ ] `flutter pub get` runs without errors
- [ ] App launches and shows splash screen
- [ ] Can navigate to Landing → Login → Register
- [ ] Form validation works
- [ ] API base URL configured
- [ ] No console errors or warnings
- [ ] One API endpoint tested (login recommended)

---

## 📞 Need Help?

### Check These First:
1. **Console Output** - Read error messages carefully
2. **README.md** - Full documentation
3. **copilot-instructions.md** - Development guidelines
4. **Code Comments** - Inline examples in providers
5. **Model Classes** - See examples of fromJson/toJson

### Common Error Solutions:
| Error | Solution |
|-------|----------|
| "Provider is null" | Add provider to MultiProvider in main.dart |
| "Route not found" | Add route to app_router.dart |
| "API 404" | Check endpoint in api_endpoints.dart |
| "Token error" | Check login response includes token |
| "Widget not updating" | Call notifyListeners() after data change |

---

## 🎓 Learning Path

**Week 1: Foundation**
- Understand the architecture (5 layers)
- Study how one screen works completely
- Try modifying one screen UI

**Week 2: Development**
- Implement 3-4 core screens
- Connect to real API
- Test authentication flow

**Week 3: Enhancement**
- Add remaining screens
- Implement offline features
- Performance optimization

---

**You're ready to start! 🚀 Run `flutter run` now and see your app in action!**

---

Created: March 2026  
Version: 1.0.0 MVP  
Status: Full Infrastructure Complete
