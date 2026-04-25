import 'package:go_router/go_router.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/public/landing_screen.dart';
import '../../presentation/screens/public/login_screen.dart';
import '../../presentation/screens/public/register_screen.dart';
import '../../presentation/screens/public/course_list_screen.dart';
import '../../presentation/screens/public/course_detail_screen.dart';
import '../../presentation/screens/student/home_screen.dart';
import '../../presentation/screens/student/my_learning_screen.dart';
import '../../presentation/screens/student/subscription_screen.dart';
import '../../presentation/screens/student/profile_screen.dart';
import '../../presentation/screens/student/course_syllabus_screen.dart';
import '../../presentation/screens/student/lesson_player_screen.dart';
import '../../presentation/screens/student/certificate_screen.dart';
import '../../presentation/screens/admin/admin_dashboard_screen.dart';
import '../../presentation/screens/admin/user_management_screen.dart';
import '../../presentation/screens/admin/edit_user_screen.dart';
import '../../presentation/screens/admin/course_management_screen.dart';
import '../../presentation/screens/admin/create_edit_course_screen.dart';
import '../../presentation/screens/admin/lesson_editor_screen.dart';
import '../../providers/auth_provider.dart';

class AppRouter {
  static GoRouter router(AuthProvider authProvider) {
    return GoRouter(
      initialLocation: '/',
      refreshListenable: authProvider,
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: '/landing',
          builder: (context, state) => const LandingScreen(),
        ),
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/register',
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          path: '/courses',
          builder: (context, state) => const CourseListScreen(),
        ),
        GoRoute(
          path: '/courses/:id',
          builder: (context, state) {
            final id = state.pathParameters['id'];
            final courseId = id != null ? int.tryParse(id) : null;
            return courseId != null
                ? CourseDetailScreen(courseId: courseId)
                : const CourseListScreen();
          },
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/my-learning',
          builder: (context, state) => const MyLearningScreen(),
        ),
        GoRoute(
          path: '/subscription',
          builder: (context, state) => const SubscriptionScreen(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileScreen(),
        ),
        GoRoute(
          path: '/learning/:courseId/syllabus',
          builder: (context, state) {
            final courseId = state.pathParameters['courseId'];
            final id = courseId != null ? int.tryParse(courseId) : null;
            return id != null
                ? CourseSyllabusScreen(courseId: id)
                : const HomeScreen();
          },
        ),
        GoRoute(
          path: '/learning/:courseId/:lessonId',
          builder: (context, state) {
            final courseId = state.pathParameters['courseId'];
            final lessonId = state.pathParameters['lessonId'];
            final cId = courseId != null ? int.tryParse(courseId) : null;
            final lId = lessonId != null ? int.tryParse(lessonId) : null;
            return cId != null && lId != null
                ? LessonPlayerScreen(courseId: cId, lessonId: lId)
                : const HomeScreen();
          },
        ),
        GoRoute(
          path: '/certificates/:id',
          builder: (context, state) {
            final id = state.pathParameters['id'];
            final certificateId = id != null ? int.tryParse(id) : null;
            return certificateId != null
                ? CertificateScreen(certificateId: certificateId)
                : const HomeScreen();
          },
        ),
        // Admin routes
        GoRoute(
          path: '/admin',
          builder: (context, state) => const AdminDashboardScreen(),
        ),
        GoRoute(
          path: '/admin/users',
          builder: (context, state) => const UserManagementScreen(),
        ),
        GoRoute(
          path: '/admin/users/:id/edit',
          builder: (context, state) {
            final id = state.pathParameters['id'];
            final userId = id != null ? int.tryParse(id) : null;
            return userId != null
                ? EditUserScreen(userId: userId)
                : const UserManagementScreen();
          },
        ),
        GoRoute(
          path: '/admin/courses',
          builder: (context, state) => const CourseManagementScreen(),
        ),
        GoRoute(
          path: '/admin/courses/create',
          builder: (context, state) =>
              const CreateEditCourseScreen(isEdit: false),
        ),
        GoRoute(
          path: '/admin/courses/:id/edit',
          builder: (context, state) {
            final id = state.pathParameters['id'];
            final courseId = id != null ? int.tryParse(id) : null;
            return courseId != null
                ? CreateEditCourseScreen(isEdit: true, courseId: courseId)
                : const CourseManagementScreen();
          },
        ),
        GoRoute(
          path: '/admin/lessons/:id/edit',
          builder: (context, state) {
            final id = state.pathParameters['id'];
            final lessonId = id != null ? int.tryParse(id) : null;
            return lessonId != null
                ? LessonEditorScreen(lessonId: lessonId)
                : const CourseManagementScreen();
          },
        ),
      ],
      redirect: (context, state) {
        final isAuthenticated = authProvider.isAuthenticated;
        final isAdmin = authProvider.isAdmin;
        final location = state.matchedLocation;

        // Splash should always be accessible initially
        if (location == '/') {
          return null;
        }

        // If not authenticated, redirect to landing unless on public pages
        if (!isAuthenticated) {
          if (location == '/landing' ||
              location == '/login' ||
              location == '/register' ||
              location.startsWith('/courses')) {
            return null;
          }
          return '/landing';
        }

        // If authenticated, prevent access to auth pages
        if (location == '/landing' ||
            location == '/login' ||
            location == '/register') {
          return isAdmin ? '/admin' : '/home';
        }

        // Protect admin routes
        if (location.startsWith('/admin')) {
          if (!isAdmin) {
            return '/home';
          }
        }

        // Student routes
        if ([
          '/home',
          '/my-learning',
          '/subscription',
          '/profile',
        ].contains(location) ||
            location.startsWith('/learning') ||
            location.startsWith('/certificates')) {
          if (!isAuthenticated) {
            return '/login';
          }
        }

        return null;
      },
    );
  }
}
