//App releted all configaration in here

import "package:e_comerce_ost_b7/features/auth/ui/screens/splash_screen.dart";
import "package:e_comerce_ost_b7/features/common/ui/screens/main_bottom_nav_screen.dart";
import "package:e_comerce_ost_b7/features/product/ui/screens/product_details_screen.dart";
import "package:flutter/material.dart";
import "package:get/get_navigation/src/root/get_material_app.dart";
import "../features/auth/ui/screens/complete_profile_screen.dart";
import "../features/auth/ui/screens/email_verification_screen.dart";
import "../features/auth/ui/screens/otp_verification_screen.dart";
import "../features/category/ui/screens/category_list_screen.dart";
import "../features/product/ui/screens/product_list_screen.dart";
import "app_theme_data.dart";
import "controller_binder.dart";

class CraftyBay extends StatefulWidget {
  const CraftyBay({super.key});

  @override
  State<CraftyBay> createState() => _CraftyBayState();
}

class _CraftyBayState extends State<CraftyBay> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppThemeData.lightThemeData,
      darkTheme: AppThemeData.darkThemeData,
      themeMode: ThemeMode.light,
      initialBinding: ControllerBinder(),
      initialRoute: "/",
      onGenerateRoute: (RouteSettings settings) {
        late Widget widget;
        if (settings.name == SplashScreen.routeName) {
          widget = const SplashScreen();
        } else if (settings.name == EmailVerificationScreen.routeName) {
          widget = const EmailVerificationScreen();
        } else if (settings.name == OtpVerificationScreen.routeName) {
          widget = const OtpVerificationScreen();
        } else if (settings.name == CompleteProfileScreen.routeName) {
          widget = const CompleteProfileScreen();
        } else if (settings.name == MainBottomNavScreen.routeName) {
          widget = const MainBottomNavScreen();
        } else if (settings.name == CategoryListScreen.routeName) {
          widget = const CategoryListScreen();
        } else if (settings.name == ProductListScreen.routeName) {
          String name = settings.arguments as String;
          widget = ProductListScreen(categoryName: name);
        } else if (settings.name== ProductDetailsScreen.routeName ){
          int productId = settings.arguments as int;
          widget = ProductDetailsScreen(productId:productId ,);
        } else {
          widget = const SplashScreen();
        }


        return MaterialPageRoute(
          builder: (ctx) {
            return widget;
          },
        );
      },
    );
  }
}
