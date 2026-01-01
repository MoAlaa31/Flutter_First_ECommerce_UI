import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mobile_test/cores/resources/app_colors.dart';
import 'package:mobile_test/cores/resources/app_images.dart';
import 'package:mobile_test/features/home_nav/Home/view.dart';
import 'package:mobile_test/features/signing/signupPage.dart';
import 'package:mobile_test/features/widgets/text_form_item.dart';

class Loginpage extends StatelessWidget {
  const Loginpage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Container(
            child: Icon(Icons.arrow_back_ios, color: AppColors.primaryColor, size: 18)),
        ),
        title: Text(
          "Sign In",
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(child: Image.asset(AppImages.signinImage, width: 300, height: 300,)),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      "Please enter your Email and\nPassword to access your account",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: Color(0xff6D3805),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 29),
                  TextFormItem_(
                    hintText: "Type your Email",
                    label: "Email",
                    isPassword: false,
                  ),

                  SizedBox(height: 29),
                  TextFormItem_(
                    hintText: "Type your Password",
                    label: "Password",
                    isPassword: true,
                  ),
                  SizedBox(height: 5),
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      "Forgot Password",
                      textAlign: TextAlign.end,
                      style: TextStyle(color: AppColors.primaryColor, fontSize: 14),
                    ),
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: (){
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) {
                              return HomePage();
                            },
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        fixedSize: Size(double.infinity, 50),
                      ),
                      child: Text(
                        "Sign In",
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "Dont have an account? ",
                          style: TextStyle(
                            color: Color(0xff6D3805),
                            fontSize: 18,
                          ),
                        ),
                        TextSpan(
                          text: "Sign Up",
                          style: TextStyle(color: AppColors.primaryColor, fontSize: 18),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (context) {
                                    return Signuppage();
                                  },
                                ),
                              );
                            },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
