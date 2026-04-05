import 'package:daleelak/core/presenation/screens/main_screen.dart';
import 'package:daleelak/core/presenation/screens/splash_screen.dart';
import 'package:daleelak/features/auth/presentation/screens/signin_screen.dart';
import 'package:daleelak/features/auth/presentation/screens/signup_screen.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/signup',
      name: 'signUup',
      builder: (context, state) => SignUpScreen(),
    ),
    GoRoute(
      path: '/signin',
      name: 'signin',
      builder: (context, state) => SignInScreen(),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => MainScreen(),
    ),
  ],
);
