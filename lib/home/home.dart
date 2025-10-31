import 'package:flutter/material.dart';
import 'package:loginui/widget/social_button.dart';

import '../widget/gradient_button.dart';
import '../widget/login_fields.dart';

class LoginUI extends StatefulWidget {
  const LoginUI({super.key});

  @override
  State<LoginUI> createState() => _LoginUIState();
}

class _LoginUIState extends State<LoginUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:LoginUI(),
    );
  }

  Widget LoginUI(){
    return SingleChildScrollView(
      child: Column(
        children: [
          Image.asset("assets/images/signin_balls.png"),
          const Text("Sign In",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 50,
          ),),
          const SizedBox(height: 50,),
          SocialButton(iconPath: "assets/icons/g_logo.svg", label: "Continue With Google",
            onPressed: (){},
          ),
          const SizedBox(height: 25,),
          SocialButton(iconPath: "assets/icons/f_logo.svg", label: "Continue With Facebook", horizontalPadding:90,
            onPressed: (){},
          ),
          const SizedBox(height: 20,),
          const Text("or",style: TextStyle(
            fontSize: 17,
          ),),
          const SizedBox(height: 30,),
          loginFields(hintText: "Username",),
          const SizedBox(height: 30,),
          loginFields(hintText: "Password",),
          const SizedBox(height: 30,),
          const GradientButton(),
        ],
      ),
    );
  }
}
