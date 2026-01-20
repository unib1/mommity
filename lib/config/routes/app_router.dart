import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/welcome/welcome_screen.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/onboarding/account_details_screen.dart';
import '../../presentation/screens/onboarding/pregnancy_details_screen.dart';
import '../../presentation/screens/onboarding/circle_of_support_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/learn/learn_screen.dart';
import '../../presentation/screens/learn/lesson_detail_screen.dart';
import '../../presentation/screens/danger_checker/danger_checker_screen.dart';
import '../../presentation/screens/birth_preparedness/birth_preparedness_screen.dart';
import '../../presentation/screens/community/community_screen.dart';
import '../../presentation/screens/calendar/calendar_screen.dart';
import '../../presentation/screens/settings/settings_screen.dart';
import '../../presentation/screens/main/main_navigation_screen.dart';

// Route names
class Routes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String accountDetails = '/account-details';
  static const String pregnancyDetails = '/pregnancy-details';
  static const String circleOfSupport = '/circle-of-support';
  static const String main = '/main';
  static const String home = '/home';
  static const String learn = '/learn';
  static const String lessonDetail = '/learn/lesson/:lessonId';
  static const String dangerChecker = '/danger-checker';
  static const String birthPreparedness = '/birth-preparedness';
  static const String community = '/community';
  static const String calendar = '/calendar';
  static const String settings = '/settings';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: Routes.splash,
    debugLogDiagnostics: true,
    routes: [
      // Splash
      GoRoute(
        path: Routes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Welcome
      GoRoute(
        path: Routes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      
      // Login
      GoRoute(
        path: Routes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      
      // Onboarding
      GoRoute(
        path: Routes.accountDetails,
        builder: (context, state) => const AccountDetailsScreen(),
      ),
      GoRoute(
        path: Routes.pregnancyDetails,
        builder: (context, state) => const PregnancyDetailsScreen(),
      ),
      GoRoute(
        path: Routes.circleOfSupport,
        builder: (context, state) => const CircleOfSupportScreen(),
      ),
      
      // Main Navigation (Bottom Nav)
      GoRoute(
        path: Routes.main,
        builder: (context, state) => const MainNavigationScreen(),
      ),
      
      // Individual Screens
      GoRoute(
        path: Routes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      
      GoRoute(
        path: Routes.learn,
        builder: (context, state) => const LearnScreen(),
        routes: [
          GoRoute(
            path: 'lesson/:lessonId',
            builder: (context, state) {
              final lessonId = state.pathParameters['lessonId']!;
              return LessonDetailScreen(lessonId: lessonId);
            },
          ),
        ],
      ),
      
      GoRoute(
        path: Routes.dangerChecker,
        builder: (context, state) => const DangerCheckerScreen(),
      ),
      
      GoRoute(
        path: Routes.birthPreparedness,
        builder: (context, state) => const BirthPreparednessScreen(),
      ),
      
      GoRoute(
        path: Routes.community,
        builder: (context, state) => const CommunityScreen(),
      ),
      
      GoRoute(
        path: Routes.calendar,
        builder: (context, state) => const CalendarScreen(),
      ),
      
      GoRoute(
        path: Routes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});
