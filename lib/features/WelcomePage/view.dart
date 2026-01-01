import 'package:flutter/material.dart';
import 'package:mobile_test/cores/resources/app_images.dart';
import 'package:mobile_test/features/signing/signinPage.dart';
import 'package:mobile_test/features/signing/signupPage.dart';

class Welcomepage extends StatelessWidget {
  const Welcomepage({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Color(0xffFF5E00);
    final secondryColor = Color(0xff7F4E1D);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    Image.asset(AppImages.signupImage),
                    SizedBox(height: 18),
                    Text(
                      "Welcome to our app",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: secondryColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 18),
                    Text(
                      "Shop online and get groceries\ndelivered from stores to your home\nin as fast as 1 hour.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: secondryColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return Signuppage();
                              },
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          fixedSize: Size(double.infinity, 50),
                        ),
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return Loginpage();
                              },
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          fixedSize: Size(double.infinity, 50),
                          side: BorderSide(color: primaryColor, width: 1),
                        ),
                        child: Text(
                          "Sign In",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                            color: primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
