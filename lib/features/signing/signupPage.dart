import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mobile_test/cores/resources/app_colors.dart';
import 'package:mobile_test/features/signing/signinPage.dart';
import 'package:mobile_test/features/widgets/text_form_item.dart';

class Signuppage extends StatelessWidget {
  const Signuppage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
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
          "Sign Up",
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 24,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset("assets/images/login.png", width: 278, height: 278),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      "Please enter your information to\ncreate an account.",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: Color(0xff6D3805),
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  TextFormItem_(
                    label: "Name",
                    hintText: "Type your Name",
                    isPassword: false,
                  ),
                  SizedBox(height: 10),
                  TextFormItem_(
                    label: "Email",
                    hintText: "Type your Email",
                    isPassword: false,
                  ),
                  SizedBox(height: 10),
                  TextFormItem_(
                    label: "Password",
                    hintText: "Type your Password",
                    isPassword: true,
                  ),
                  SizedBox(height: 10),
                  TextFormItem_(
                    label: "Confirm Password",
                    hintText: "Retype your Password",
                    isPassword: true,
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: (){
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) {
                              return Loginpage();
                            },
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        fixedSize: Size(double.infinity, 50),
                      ),
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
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
                          text: "Already Have an account? ",
                          style: TextStyle(
                            color: Color(0xff6D3805),
                            fontSize: 18,
                          ),
                        ),
                        TextSpan(
                          text: "Sign In",
                          style: TextStyle(color: AppColors.primaryColor, fontSize: 18),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (context) {
                                    return Loginpage();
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
