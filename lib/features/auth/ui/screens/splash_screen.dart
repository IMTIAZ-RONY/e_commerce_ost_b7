import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/assets_path.dart';
import '../../../common/ui/screens/main_bottom_nav_screen.dart';
import '../widgets/app_logo_widget.dart';
import 'email_verification_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName="/";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _moveToNextScreen();
  }
  Future<void>_moveToNextScreen()async{
    await Future.delayed(Duration(seconds: 3));
 Navigator.pushReplacementNamed(context,MainBottomNavScreen.routeName );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
              AppLogoWidget(),
              Spacer(),
              CircularProgressIndicator(
                color: AppColors.themeColor,
                strokeWidth: 4,
              ),
              SizedBox(height: 24,),
              Text("Version 1.0",style:TextStyle(color:Colors.grey,fontSize:12 )),

            ]
          ),
        ),
      )
    );
  }
}


