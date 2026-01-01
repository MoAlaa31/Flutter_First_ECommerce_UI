import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:mobile_test/cores/resources/app_images.dart';
import 'package:mobile_test/features/WelcomePage/view.dart';


class Splashpage extends StatefulWidget {
  const Splashpage({super.key});

  @override
  State<Splashpage> createState() => _SplashpageState();
}

class _SplashpageState extends State<Splashpage> {
  @override
  void initState(){
    super.initState();
    Future.delayed(
        Duration(seconds: 3)).then((value) {
      if(mounted){
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const Welcomepage(), // change target page
          ),
        );
      }
    }
    );
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image.asset(AppImages.splashImage)
        ],
      ),
    );
  }
}

