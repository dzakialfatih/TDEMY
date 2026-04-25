# TDEMY Flutter LMS - Development Guide

## Project Completion Status

✅ **COMPLETE SCAFFOLD** - All core files and structure created

### Fully Implemented
- Theme system (colors, dimensions, typography)
- Constants (strings, assets, API endpoints)  
- Error handling and validation
- Data models with fromJson/toJson
- API service with Dio
- Local storage (secure + shared preferences)
- All providers (6 total)
- Router with authentication guards
- All reusable widgets
- All screens (19 total) - Stubs ready for UI implementation
- Main.dart and dependencies

### Ready for Enhancement
The following screens are created as functional stubs and ready for UI implementation:
1. **Public Screens**: Landing, Login, Register, Course List, Course Detail
2. **Student Screens**: Home, My Learning, Subscription, Profile, Course Syllabus, Lesson Player, Certificate
3. **Admin Screens**: Dashboard, User Management, Course Management, Lesson Editor

## Quick Start

### For New Developers

1. **Get dependencies**:
   ```bash
   flutter pub get
   ```

2. **Configure API**:
   Edit `lib/core/constants/api_endpoints.dart`
   ```dart
   static const String baseUrl = 'YOUR_BACKEND_URL';
   ```

3. **Run app**:
   ```bash
   flutter run
   ```

4. **Next steps**: 
   - Implement UI for stub screens
   - Connect API endpoints in services
   - Test with actual backend

## Architecture Overview

### Layers
1. **Presentation**: Screens & Widgets (UI)
2. **Providers**: State management (ChangeNotifier)
3. **Data**: Models, Services, Local Storage
4. **Core**: Theme, Constants, Utils, Router

### State Flow
```
UI (Widget) → Consumer<Provider> → Provider (ChangeNotifier)
                                    ↓
                            API Service / Local Storage
```

### Navigation Flow
```
GoRouter (app_router.dart)
↓
Auth Guard (checks isAuthenticated, role)
↓
Route Redirect (student/admin/public)
↓
Screen Display
```

## Key Development Tasks

### 1. Screen Implementation
**Each screen needs**:
- Load data in initState via provider
- Show loading skeleton while fetching
- Handle errors with retry button
- Display empty state if no data
- Implement actual UI (currently placeholders)

**Example Pattern**:
```dart
Consumer<CourseProvider>(
  builder: (ctx, provider, _) {
    if (provider.isLoading) return ShimmerList();
    if (provider.hasError) return ErrorStateWidget(...);
    if (provider.courses.isEmpty) return EmptyStateWidget(...);
    
    return ListView(children: [...]); // Your UI here
  },
)
```

### 2. API Integration
**Services handle API calls**:
- `auth_service.dart` - Login, register, logout
- `course_service.dart` - Get courses
- `enrollment_service.dart` - Enroll, track progress
- `user_service.dart` - User management (admin)
- `admin_dashboard_service.dart` - Stats

**Each service returns typed models** - never raw JSON to UI

### 3. Form Handling
**Use AppTextField for all inputs**:
- Built-in validation
- Password toggle
- Consistent styling
- Proper error display

**Validate before submit**:
```dart
if (!formKey.currentState!.validate()) return;
await provider.submitData(...);
```

### 4. Widget Development
**All custom widgets in**:
- `presentation/widgets/common/` - Shared
- `presentation/widgets/student/` - Student features
- `presentation/widgets/admin/` - Admin features

**Always use**:
- const constructors
- Proper ThemeData access
- AppColors & AppDimens

## Common Patterns

### Loading Data in Screen
```dart
@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    context.read<MyProvider>().loadData();
  });
}
```

### Displaying Typed Data
```dart
final course = provider.course; // CourseModel, not Map
Text(course.title); // Safe - typed
```

### Error Handling
```dart
Future<void> loadData() async {
  _isLoading = true;
  _hasError = false;
  notifyListeners();
  
  try {
    _data = await _service.getData();
  } on AppException catch (e) {
    _errorMessage = e.message;
    _hasError = true;
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}
```

### Navigation with Parameters
```dart
context.go('/courses/${course.id}');
context.go('/admin/users/${user.id}/edit');
```

## Styling Guidelines

### Colors
- Use `AppColors.primary` not `Color(0xFFCC1B1B)`
- All 20+ colors predefined
- Automatic light/dark support ready

### Spacing
- Use `AppDimens.paddingL` not hardcoded 16
- Consistent 8dp grid system
- Button height: 48dp
- Input height: 52dp

### Text
- Always use theme text styles
- `bodySmall`, `bodyMedium`, `bodyLarge`
- `labelSmall`, `labelMedium`, `labelLarge`
- `headlineSmall`, `headlineMedium`

## Testing Checklist

### Before Deployment
- [ ] All screens show proper loading states
- [ ] Error states have retry buttons
- [ ] Empty states display meaningful messages
- [ ] Forms validate before submission
- [ ] Network errors handled gracefully
- [ ] No hardcoded strings (use AppStrings)
- [ ] No hardcoded colors (use AppColors)
- [ ] No hardcoded spacing (use AppDimens)
- [ ] All controllers disposed properly
- [ ] Back buttons work from all screens
- [ ] Bottom navigation works correctly
- [ ] Admin drawer navigation works
- [ ] Offline mode shows appropriate messages

## Performance Tips

1. **Use const widgets** - Reduces rebuilds
2. **Use Consumer wrapping** - Only rebuilds when provider changes
3. **Pagination** - Load 10 items at a time, not all
4. **Lazy loading** - Load images with CachedNetworkImage
5. **Shimmer skeletons** - Better UX than spinners

## Debugging

### Common Issues

**"No token found"**
- Check LocalStorage.saveToken() is called after login
- Verify JWT token format in response

**"Route not found"**
- Check route path in AppRouter exactly matches
- Verify parameters are being passed correctly

**"Provider is null"**
- Ensure provider is registered in MultiProvider
- Use context.read/watch, not direct access

**"Widgets not updating"**
- Call notifyListeners() after state changes
- Use Consumer or context.watch for reactivity

### Enable Logging
```dart
// In api_service.dart, add:
_dio.interceptors.add(LoggingInterceptor());
```

## Code Standards

### File Naming
- Dart files: `snake_case.dart`
- Classes: `PascalCase`
- Variables/methods: `camelCase`

### Imports Organization
```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// External packages

import '../relative/paths.dart';
// Relative imports
```

### Documentation
```dart
/// Brief description of what this does
/// 
/// Can include parameter and return descriptions
void myFunction() { }
```

## Next Priority Tasks

1. **Implementation of all screen UIs** - Most important
2. **Backend API testing** - Critical for functionality
3. **Error message localization** - Nice to have
4. **Analytics integration** - Nice to have
5. **Push notifications** - Nice to have

## Resources

- **Flutter Docs**: https://flutter.dev/docs
- **Provider Package**: https://pub.dev/packages/provider
- **GoRouter Guide**: https://pub.dev/packages/go_router
- **Design System**: See `lib/core/theme/`
- **API Specs**: See `lib/core/constants/api_endpoints.dart`

## Connected Services

The app connects to a REST API with these main endpoints:

```
Base URL: {YOUR_API_BASE_URL}

POST   /auth/login          - User login
POST   /auth/register       - New user registration
GET    /auth/profile        - Get current user
POST   /auth/logout         - User logout

GET    /courses             - List all courses (public)
GET    /courses/:id         - Course details
GET    /enrollments/my      - User's enrolled courses
POST   /enrollments         - Enroll in course
GET    /learning/:cid/:lid  - Get lesson content
POST   /enrollments/:id/complete - Mark complete

GET    /certificates        - User certificates
GET    /admin/dashboard     - Admin stats (requires admin role)
GET    /admin/users         - Manage users (admin only)
GET    /admin/courses       - Manage courses (admin only)
```

See `lib/data/services/` for implementation examples.

---

**Last Updated**: March 2026  
**Status**: MVP Complete - Ready for UI Implementation
