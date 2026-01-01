import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_test/cores/resources/app_colors.dart';
import 'package:mobile_test/cores/resources/app_images.dart';
import 'dart:math';

import 'package:mobile_test/features/signing/signinPage.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool isSwitchOn = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Icon(Icons.arrow_back_ios, color: AppColors.primaryColor),
        ),
        leadingWidth: 12,
        title: Text(
          "Profile",
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 35),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppImages.userIcon,
                        colorFilter: ColorFilter.mode(
                          AppColors.secondryColor,
                          BlendMode.srcIn,
                        ),
                        width: 20,
                        height: 24,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Edit Profile",
                        style: TextStyle(
                          color: AppColors.secondryColor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.secondryColor,
                    size: 20,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Transform.scale(
                        scaleY: -1,
                        child: Transform.rotate(
                          angle: -(3 * pi) / 4,
                          child: Icon(
                            Icons.vpn_key,
                            color: AppColors.secondryColor,
                            size: 40,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Change Password",
                        style: TextStyle(
                          color: AppColors.secondryColor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.secondryColor,
                    size: 20,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.credit_card,
                        color: AppColors.secondryColor,
                        size: 40,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "My Cards",
                        style: TextStyle(
                          color: AppColors.secondryColor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.secondryColor,
                    size: 20,
                  ),
                ],
              ),
              Text(
                "App Settings",
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.notifications,
                        color: AppColors.secondryColor,
                        size: 40,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Notifications",
                        style: TextStyle(
                          color: AppColors.secondryColor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Switch(
                    activeColor: AppColors.primaryColor,
                    value: isSwitchOn,
                    onChanged: (value) {
                      setState(() {
                        isSwitchOn = value;
                      });
                    },
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.g_translate_outlined,
                        color: AppColors.secondryColor,
                        size: 40,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Language",
                        style: TextStyle(
                          color: AppColors.secondryColor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "English   ",
                        style: TextStyle(
                          color: AppColors.secondryColor,
                          fontSize: 18,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.secondryColor,
                        size: 20,
                      ),
                    ],
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) {
                        return Loginpage();
                      },
                    ),
                  );
                },
                child: Row(
                  children: [
                    Icon(
                      Icons.logout_outlined,
                      color: AppColors.secondryColor,
                      size: 40,
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Logout",
                      style: TextStyle(
                        color: AppColors.secondryColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
