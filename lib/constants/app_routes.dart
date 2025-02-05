import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:morp_app/constants/route_constant.dart';
import 'package:morp_app/features/authentication/view/screens/otp_screen.dart';
import 'package:morp_app/features/authentication/view/screens/signin_screen.dart';
import 'package:morp_app/features/dashboard/view/screen/maid_screen.dart';
import 'package:morp_app/features/onboarding/view/screens/onboarding_screen.dart';

import '../features/authentication/view/screens/signup_screen.dart';
import '../features/dashboard/view/screen/dashboard_screen.dart';
import '../features/splash/view/splash_screen.dart';

class AppRouter {
  static GoRouter router = GoRouter(routes: [
    // _createRoute(AppRoutes.initialRoute, SplashScreen()),
    _createRoute(AppRoutes.initialRoute, DashboardScreen()),
    _createRoute(AppRoutes.signin_screen, SignInScreen()),
    _createRoute(AppRoutes.signup_screen, SignUpScreen()),
    _createRoute(AppRoutes.onboarding_screen, OnboardingScreen()),
    _createRoute(AppRoutes.otp_screen, OtpScreen()),
    _createRoute(AppRoutes.dashboard_screen, DashboardScreen()),
    _createRoute(AppRoutes.maid_screen, MaidScreen()),
  ]);

  static GoRoute _createRoute(String path, Widget child) {
    return GoRoute(
      path: path,
      name: path,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, child),
    );
  }

  static Page _buildTransitionPage(
      BuildContext context, GoRouterState state, Widget child) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    );
  }
}
