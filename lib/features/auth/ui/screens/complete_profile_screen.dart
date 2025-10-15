
import 'package:e_comerce_ost_b7/features/auth/ui/widgets/app_logo_widget.dart';
import 'package:flutter/material.dart' ;

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});
  static const String routeName="/complete-profile";

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final TextEditingController _firstNameTEController=TextEditingController();
  final TextEditingController _lastNameTEController=TextEditingController();
  final TextEditingController _mobileNameTEController=TextEditingController();
  final TextEditingController _cityNameTEController=TextEditingController();
  final TextEditingController _addressNameTEController=TextEditingController();
  final GlobalKey<FormState> _formKey=GlobalKey<FormState>();

  @override
 void dispose(){
    super.dispose();
    _firstNameTEController.dispose();
    _lastNameTEController.dispose();
    _mobileNameTEController.dispose();
    _cityNameTEController.dispose();
    _addressNameTEController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold (
      body:SafeArea(
         child: SingleChildScrollView(
           child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                SizedBox(height: 60,),
                AppLogoWidget(
                  height: 100,
                  width: 100,
                ),
                SizedBox(height: 24,),
                Text("Complete Profile",style:Theme.of(context).textTheme.titleLarge),
                SizedBox(height: 6,),
                Text("Get started with us with your details",style:Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.w600
                )),
                SizedBox(height: 24,),
                _buildColumn(),
                SizedBox(height: 24,),
                ElevatedButton(
                  onPressed: (){
                    //if(_formKey.currentState!.validate()){}
                  },
                  child: Text("Complete"),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildColumn() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _firstNameTEController,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            keyboardType: TextInputType.name,
            validator: (String? value){
              if(value?.trim().isEmpty??true){
                return "Please enter first name";
              }
              if(value!.length<3){
                return "Please enter a valid first name";
              }
              return null;
              },
            decoration: InputDecoration(
              hintText: "First Name",
            ),
          ),
          SizedBox(height: 8,),
          TextFormField(
            keyboardType: TextInputType.name,
            controller: _lastNameTEController,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (String? value){
              if(value?.trim().isEmpty??true){
                return "Please enter last name";
              }
              if(value!.length<3){
                return "Please enter a valid last name";
              }
              return null;
            },
            decoration:InputDecoration(
              hintText: "Last Name",
            ),
          ),
          SizedBox(height: 8,),
          TextFormField(
            keyboardType: TextInputType.phone,
            controller: _mobileNameTEController,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            maxLength: 11,
            validator: (String? value){
              if(value?.trim().isEmpty??true){
                return "Please enter mobile number";
              }
              if(RegExp(r'^01[3-9]\d{8}$').hasMatch(value!)==false){
                return "Please enter a valid mobile number";
              }
              return null;
            },
            decoration: InputDecoration(
              hintText: "Mobile",
            ),
          ),
          SizedBox(height: 8,),
          TextFormField(
            keyboardType: TextInputType.name,
            controller: _cityNameTEController,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              hintText: "City",
            ),
          ),
          SizedBox(height: 8,),
          TextFormField(
            keyboardType: TextInputType.streetAddress,
            controller: _addressNameTEController,
            autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (String? value){
                if(value?.trim().isEmpty??true){
                  return "Please enter your shipping address name";
                }
                return null;
              },
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Shipping Address",

            )

          ),
        ],
      ),
    );
  }
}
