# TDEMY - Learning Management System Mobile App

A complete Flutter mobile application implementing a Learning Management System (LMS) for both students and administrators.

## Project Overview

TDEMY is a fully-featured mobile learning platform that provides:

- **Student Features**: Browse courses, enroll, track progress, watch lessons, earn certificates
- **Admin Features**: Manage users, create/edit courses, track enrollment statistics
- **Authentication**: Secure login and registration system
- **State Management**: Provider-based state management
- **Navigation**: GoRouter for type-safe navigation
- **Offline Support**: Graceful offline handling with cached data

## Technology Stack

- **Framework**: Flutter 3.3.0+
- **Language**: Dart 3.0.0+
- **State Management**: Provider 6.1.2
- **Navigation**: GoRouter 13.2.0
- **HTTP Client**: Dio 5.4.3
- **Local Storage**: Shared Preferences + Flutter Secure Storage
- **UI Components**: Custom design system with reusable widgets
- **Styling**: GoogleFonts (Poppins)

## Project Structure

```
lib/
├── main.dart                       # App entry point
├── core/                           # Core application settings
│   ├── theme/                      # Theme configuration (colors, dimensions, typography)
│   ├── constants/                  # App strings, assets, API endpoints
│   ├── router/                     # GoRouter navigation setup
│   ├── utils/                      # Validators, date formatting utilities
│   └── errors/                     # Custom exception handling
├── data/                           # Data layer
│   ├── models/                     # Data models with fromJson/toJson
│   ├── services/                   # API service and business logic
│   └── local/                      # Local storage management
├── providers/                      # State management providers
├── presentation/                   # UI layer
│   ├── screens/                    # Page-level widgets
│   │   ├── splash/                 # Splash screen
│   │   ├── public/                 # Landing, auth, course browsing
│   │   ├── student/                # Student dashboard and learning
│   │   └── admin/                  # Admin management screens
│   └── widgets/                    # Reusable components
│       ├── common/                 # Shared across app
│       ├── student/                # Student-specific widgets
│       └── admin/                  # Admin-specific widgets
└── pubspec.yaml                    # Dependencies
```

## Getting Started

### Prerequisites

- Flutter SDK: >= 3.3.0
- Dart SDK: >= 3.0.0
- Android SDK / Xcode (for iOS)

### Installation

1. **Clone the repository**
   ```bash
   cd TDEMY
   ```

2. **Get dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API Base URL**
   
   Edit `lib/core/constants/api_endpoints.dart`:
   ```dart
   static const String baseUrl = 'YOUR_API_BASE_URL_HERE';
   ```
   
   Examples:
   - **Android Emulator**: `http://10.0.2.2:8080/api/v1`
   - **iOS Simulator**: `http://localhost:8080/api/v1`
   - **Production**: `https://api.tdemy.com/api/v1`

4. **Run the app**
   ```bash
   flutter run
   ```

## Architecture

### Design Patterns

- **Provider Pattern**: For state management and dependency injection
- **Repository Pattern**: Data layer abstraction
- **MVC**: Clean separation of concerns
- **Singleton Pattern**: For API service instances

### Key Features

#### Authentication Flow
- `AuthProvider` manages login/registration/logout
- Tokens stored securely in `FlutterSecureStorage`
- User role determines navigation paths (student/admin)

#### Course Management
- `CourseProvider` handles course list, filtering, and search
- Pagination for large datasets
- Optimistic UI updates for better UX

#### Admin Dashboard
- `AdminDashboardProvider` aggregates statistics
- Real-time user and course lists
- User management and course creation/editing

#### Lesson Player
- `LessonPlayerProvider` tracks progress
- Video streaming with Chewie player
- Mark lessons complete with progress updates

## Design System

### Colors (AppColors)
- **Primary**: #CC1B1B (Red)
- **Dark**: #1A1A2E (Navy)
- **Light**: #FFEBEB (Light Red)
- **Status Colors**: Success, Warning, Danger, Info

### Dimensions (AppDimens)
- Padding: XS(4), S(8), M(12), L(16), XL(20), XXL(24)
- Border Radius: S(6), M(8), L(12), XL(16), XXL(24)
- Button Height: 48dp
- Input Height: 52dp

### Typography
- Font Family: Poppins (via GoogleFonts)
- All text styles defined in theme

## API Integration

### Available Endpoints

```dart
// Authentication
POST /auth/login
POST /auth/register
GET /auth/profile
POST /auth/logout

// Courses (Public)
GET /courses
GET /courses/:id

// Enrollments
GET /enrollments/my
POST /enrollments
GET /enrollments/:courseId/progress
POST /enrollments/:enrollmentId/complete

// Learning
GET /learning/:courseId/syllabus
GET /learning/:courseId/:lessonId

// Certificates
GET /certificates
GET /certificates/:id

// Admin
GET /admin/dashboard/stats
GET /admin/users
GET /admin/courses
```

## Error Handling

All API errors are wrapped in `AppException` with:
- User-friendly error messages
- HTTP status codes
- Automatic error state UI rendering
- Retry mechanisms for all data fetches

## State Management

### Providers

1. **AuthProvider**: User authentication and session management
2. **CourseProvider**: Course listing and filtering
3. **AdminDashboardProvider**: Dashboard statistics
4. **UserManagementProvider**: User CRUD operations
5. **CourseManagementProvider**: Course administration
6. **LessonPlayerProvider**: Lesson streaming and progress

All providers use `ChangeNotifier` for reactive updates.

## Screens Implemented

### Public Screens
- ✅ Splash Screen
- ✅ Landing Screen
- ✅ Login Screen
- ✅ Register Screen
- ✅ Course List Screen
- ⚙️ Course Detail Screen (Stub)

### Student Screens
- ⚙️ Home Screen (Bottom Navigation)
- ⚙️ My Learning Screen
- ⚙️ Subscription Screen
- ⚙️ Profile Screen
- ⚙️ Course Syllabus Screen
- ⚙️ Lesson Player Screen
- ⚙️ Certificate Screen

### Admin Screens
- ⚙️ Admin Dashboard
- ⚙️ User Management
- ⚙️ Edit User
- ⚙️ Course Management
- ⚙️ Create/Edit Course
- ⚙️ Lesson Editor

**Legend**: ✅ = Fully Implemented | ⚙️ = Stub/Placeholder (Ready for Implementation)

## Widgets (Reusable Components)

### Common Widgets
- `AppButton` - Versatile button with variants (primary, outlined, danger, ghost)
- `AppTextField` - Customizable text input with validation
- `StatusBadge` - Status indicator with dynamic colors
- `EmptyStateWidget` - Empty list/data placeholder
- `ErrorStateWidget` - Error display with retry button
- `ShimmerCard` - Loading skeleton
- `AppBreadcrumb` - Navigation breadcrumbs

### Student Widgets
- `CourseCard` - Course preview card
- `LessonTile` - Lesson list item
- `ProgressIndicatorBar` - Progress visualization

### Admin Widgets
- `AdminScaffold` - Admin layout wrapper with drawer navigation
- `StatCard` - Dashboard statistics display
- `CourseListTile` - Course management list item

## Form Validation

### Validators

The app includes built-in validators for:
- Required fields
- Email format
- Password strength
- Password confirmation
- Minimum length validation

Usage:
```dart
AppTextField(
  label: 'Email',
  validator: Validators.email,
  controller: emailCtrl,
)
```

## Offline Functionality

- Cached data persisted using `SharedPreferences`
- Graceful error messages when offline
- Token refresh handling
- Automatic retry on network recovery

## Customization Guide

### Adding a New Screen

1. Create screen file in `presentation/screens/[type]/`
2. Create corresponding provider if needed
3. Add route to `core/router/app_router.dart`
4. Update navigation in parent screens

### Adding a New API Endpoint

1. Add endpoint to `core/constants/api_endpoints.dart`
2. Create service method in `data/services/`
3. Create provider method in `providers/`
4. Use in screens via `Consumer<Provider>`

### Theming

Modify colors/dimensions in:
- `lib/core/theme/app_colors.dart`
- `lib/core/theme/app_dimens.dart`
- Theme is automatically applied via `AppTheme.lightTheme`

## Compilation & Build

### Development Build
```bash
flutter run
```

### Production Build

**Android**:
```bash
flutter build apk --release
```

**iOS**:
```bash
flutter build ios --release
```

## Common Issues & Solutions

### Issue: Compilation errors on new screens
**Solution**: Ensure all imports are correct and providers are registered in `main.dart`

### Issue: API responses not displaying
**Solution**: 
1. Check API base URL is configured correctly
2. Verify token is saved in LocalStorage
3. Check network connectivity

### Issue: Routes not navigating
**Solution**: 
1. Verify route path in `app_router.dart`
2. Check GoRouter context availability
3. Ensure auth state is properly initialized

## Best Practices

1. ✅ Always use typed models, never `Map<String, dynamic>` to UI
2. ✅ Wrap async operations in try/catch with AppException
3. ✅ Use const constructors for all widgets
4. ✅ Handle null values with null-aware operators
5. ✅ Validate forms before submission
6. ✅ Show loading states during async operations
7. ✅ Display meaningful error messages
8. ✅ Dispose controllers and listeners properly

## Performance Optimization

- Lazy loading of list data with pagination
- Image caching with CachedNetworkImage
- Shimmer loading skeletons instead of spinners
- Efficient provider rebuilds with Consumer
- Minimal widget rebuilds with const constructors

## Testing

The project is structured for unit and widget testing. Create tests in:
```
test/
├── providers/
├── services/
├── models/
└── widgets/
```

## Deployment Checklist

- [ ] API base URL configured for production
- [ ] All screens implemented and tested
- [ ] Error messages are user-friendly
- [ ] Loading states are consistent
- [ ] Offline handling tested
- [ ] Permissions configured (Android/iOS)
- [ ] App signed for release
- [ ] Analytics integrated (if needed)

## Contributing

1. Follow the existing code structure
2. Use meaningful commit messages
3. Test changes thoroughly
4. Update documentation as needed

## License

Proprietary - TDEMY Learning Management System

## Support

For issues, feature requests, or questions, contact: support@tdemy.com

---

**Version**: 1.0.0  
**Last Updated**: March 2026  
**Status**: MVP Release
