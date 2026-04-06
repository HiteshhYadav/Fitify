import 'package:flutter/material.dart';
import '../screens/onboarding/onboarding_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/main/main_shell.dart';
import '../screens/workout/workout_detail_screen.dart';
import '../screens/workout/exercise_session_screen.dart';
import '../screens/profile/edit_profile_screen.dart';

class AppRoutes {
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String main = '/main';
  static const String workoutDetail = '/workout-detail';
  static const String exerciseSession = '/exercise-session';
  static const String editProfile = '/edit-profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case onboarding:
        return _buildRoute(const OnboardingScreen(), settings);
      case login:
        return _buildRoute(const LoginScreen(), settings);
      case signup:
        return _buildRoute(const SignupScreen(), settings);
      case main:
        return _buildRoute(const MainShell(), settings);
      case workoutDetail:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildRoute(
          WorkoutDetailScreen(
            title: args?['title'] ?? 'Workout',
            category: args?['category'] ?? 'General',
            color: args?['color'] ?? Colors.blue,
            icon: args?['icon'] ?? Icons.fitness_center,
          ),
          settings,
        );
      case exerciseSession:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildRoute(
          ExerciseSessionScreen(
            exerciseName: args?['name'] ?? 'Exercise',
          ),
          settings,
        );
      case editProfile:
        return _buildRoute(const EditProfileScreen(), settings);
      default:
        return _buildRoute(const OnboardingScreen(), settings);
    }
  }

  static PageRouteBuilder _buildRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;
        var tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 350),
    );
  }
}
