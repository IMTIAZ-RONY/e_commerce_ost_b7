import 'package:e_comerce_ost_b7/features/auth/ui/widgets/app_logo_widget.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'otp_verification_screen.dart';

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key});

  static const routeName = "/email-verification";

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(height: 80),
                  AppLogoWidget(height: 100, width: 100),
                  SizedBox(height: 24),
                  Text(
                    "Welcome Back",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Please Enter Your Email Address",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 24),
                  TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    keyboardType: TextInputType.emailAddress,
                    controller: _emailController,
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return "Please enter your email address";
                      }
                      if(EmailValidator.validate(value!)==false){
                        return "Please enter a valid email address";
                      }
                      return null;
                      },
                    decoration: InputDecoration(
                      hintText: "Email Address",
                    )

                  ),
                  SizedBox(height: 16),
                  ElevatedButton(onPressed: (){
                   // if(_formKey.currentState!.validate()){}
                    Navigator.pushNamed(context, OtpVerificationScreen.routeName);
                  }, child:  Text("Next"))

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
