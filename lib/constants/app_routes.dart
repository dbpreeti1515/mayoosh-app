import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:morp_app/constants/route_constant.dart';
import 'package:morp_app/features/authentication/view/screens/otp_screen.dart';
import 'package:morp_app/features/authentication/view/screens/signin_screen.dart';
import 'package:morp_app/features/bookings/view/screen/update_elderly_care_screen.dart';
import 'package:morp_app/features/bookings/view/screen/update_pet_screen.dart';
import 'package:morp_app/features/dashboard/view/screen/cook_screen.dart';
import 'package:morp_app/features/dashboard/view/screen/driver_screen.dart';
import 'package:morp_app/features/dashboard/view/screen/elderly_care_screen.dart';
import 'package:morp_app/features/dashboard/view/screen/maid_screen.dart';
import 'package:morp_app/features/dashboard/view/screen/nanny_screen.dart';
import 'package:morp_app/features/dashboard/view/screen/pet_screen.dart';
import 'package:morp_app/features/onboarding/view/screens/onboarding_screen.dart';

import '../features/authentication/view/screens/signup_screen.dart';
import '../features/bookings/view/screen/update_booking_screen.dart';
import '../features/bookings/view/screen/update_cook_screen.dart';
import '../features/bookings/view/screen/update_driver_screen.dart';
import '../features/bookings/view/screen/update_nanny_screen.dart';
import '../features/dashboard/view/screen/dashboard_screen.dart';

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
    _createRoute(AppRoutes.cook_screen, CookScreen()),
    _createRoute(AppRoutes.driver_screen, DriverScreen()),
    _createRoute(AppRoutes.pet_screen, PetScreen()),
    _createRoute(AppRoutes.elderly_care_screen, ElderlyCareScreen()),
    _createRoute(AppRoutes.nanny_screen, NannyScreen()),
    _createRoute(AppRoutes.update_booking_screen, UpdateBookingScreen()),
    _createRoute(AppRoutes.update_cook_screen, UpdateCookScreen()),
    _createRoute(AppRoutes.update_pet_screen, UpdatePetScreen()),
    _createRoute(AppRoutes.update_driver_screen, UpdateDriverScreen()),
    _createRoute(AppRoutes.update_elderly_care_screen, UpdateElderlyCareScreen()),
    _createRoute(AppRoutes.update_nanny_screen, UpdateNannyScreen()),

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
