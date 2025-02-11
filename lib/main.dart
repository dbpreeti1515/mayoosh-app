import 'package:flutter/material.dart';
import 'package:morp_app/features/splash/view/splash_screen.dart';
import 'constants/app_color.dart';
import 'constants/app_routes.dart';
import 'constants/app_sizer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppRes.init(context);

    // return const MaterialApp(
    //   home: SplashScreen(),
    // );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routeInformationParser: AppRouter.router.routeInformationParser,
      routerDelegate: AppRouter.router.routerDelegate,
      routeInformationProvider: AppRouter.router.routeInformationProvider,
      title: 'Morp',
      theme: ThemeData( colorScheme : ColorScheme.light(primary: AppColor.primaryColor, secondary: AppColor.secondaryColor ), scaffoldBackgroundColor: Colors.white),
    );

  }
}
