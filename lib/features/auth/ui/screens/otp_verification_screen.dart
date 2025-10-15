import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_constants.dart';
import '../widgets/app_logo_widget.dart';
import 'complete_profile_screen.dart';


class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  static const String routeName = '/otp-verification';

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _otpTEController = TextEditingController();
  late final RxInt _remainingTime= AppConstants.resendOtpTimeTimeOutInSecs.obs;
  final RxBool _enableResendCodeButton=false.obs;
  late Timer timer;
  @override
  void initState(){
    super.initState();
    _startResendCodeTimer();
  }
  void _startResendCodeTimer(){
    _remainingTime.value= AppConstants.resendOtpTimeTimeOutInSecs;
    _enableResendCodeButton.value=false;
    timer=Timer.periodic(const Duration(seconds:1),(t){
      _remainingTime.value--;
      if(_remainingTime.value==0){
        t.cancel();
        _enableResendCodeButton.value=true;
      }
    }

    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(
                    height: 80,
                  ),
                  AppLogoWidget(),
                  SizedBox(
                    height: 24,
                  ),
                  Text("Enter OTP Code",
                      style: Theme.of(context).textTheme.titleLarge),
                  SizedBox(
                    height: 6,
                  ),
                  Text(
                    "A 4 Digit OTP Code has been sent to your email.",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: 6,
                  ),
                  PinCodeTextField(
                    length: 4,
                    obscureText: false,
                    animationType: AnimationType.fade,
                    animationDuration: Duration(milliseconds: 300),
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      activeColor: AppColors.themeColor,
                      selectedColor: Color(0xFF07AEAF),
                      inactiveColor: AppColors.themeColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    keyboardType: TextInputType.number,
                    appContext: context,
                    controller: _otpTEController,
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // if(_formKey.currentState!.validate()){}
                      Navigator.pushNamed(context, CompleteProfileScreen.routeName);
                      // Navigator.push(context, MaterialPageRoute(builder:(context)=>CompleteVerificationScreen()));
                    },
                    child: Text(
                      "Next",
                    ),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  //TODO:enable button when 120s is done and invisible the text
                  //stream,timer(setState),get-x(obs)
                  Obx(()=>Visibility(
                    visible: !_enableResendCodeButton.value,
                    child: RichText(
                        text:
                        TextSpan(text: "This code will expire in ",
                            style:TextStyle(color:Colors.grey ) ,
                            children: [
                              TextSpan(
                                text: '${_remainingTime.value}s',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight:FontWeight.w700 ,
                                  color: AppColors.themeColor,
                                ),
                              )
                            ])),
                  ),),

                  SizedBox(height: 3,),
                  Obx(()=>
                      Visibility(
                        visible: _enableResendCodeButton.value,
                        child: TextButton(onPressed: (){
                          _startResendCodeTimer();
                        }, child:const Text("Resend Code")),
                      ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  @override
  void dispose(){
    timer.cancel();
    super.dispose();
  }
}
