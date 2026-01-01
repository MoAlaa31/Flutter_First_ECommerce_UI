import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:mobile_test/cores/resources/app_colors.dart';
import 'package:mobile_test/features/home_nav/Home/view.dart';
import 'package:mobile_test/features/signing/signinPage.dart';

class Categoriespage extends StatelessWidget {
  const Categoriespage({super.key, required this.showBackButton});
  final bool showBackButton;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: showBackButton ? GestureDetector(
          onTap: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) {
                  return HomePage();
                },
              ),
            );
          },
          child: Container(
            child: Icon(Icons.arrow_back_ios, color: AppColors.primaryColor, size: 18)),
        )
          :SizedBox.shrink(),
        title: Text(
          "Categories",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        )
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CupertinoSearchTextField(
                      placeholder: 'Search',
                      placeholderStyle: TextStyle(color: AppColors.secondryColor),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: AppColors.secondryColor,
                        size: 30,
                      ),
                      padding: EdgeInsets.symmetric(vertical: 15),
                      borderRadius: BorderRadius.circular(8),
                      prefixInsets: EdgeInsetsDirectional.fromSTEB(14, 0, 8, 0),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            SizedBox(height: 28),
                            CircleAvatar(
                              radius: 50.0,
                              backgroundColor: Color(0xffEDD0FF),
                              child: Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Image.asset("assets/images/figure1.png"),
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              "Fruits",
                              style: TextStyle(color: AppColors.secondryColor, fontSize: 20),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            SizedBox(height: 28),
                            CircleAvatar(
                              radius: 50.0,
                              backgroundColor: Color(0xffFFD9BA),
                              child: Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Image.asset("assets/images/figure2.png"),
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              "Vegetables",
                              style: TextStyle(color: AppColors.secondryColor, fontSize: 20),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            SizedBox(height: 28),
                            CircleAvatar(
                              radius: 50.0,
                              backgroundColor: Color(0xffFACCCC),
                              child: Image.asset(
                                "assets/images/figure11.png",
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              "Meat",
                              style: TextStyle(color: AppColors.secondryColor, fontSize: 20),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            SizedBox(height: 28),
                            CircleAvatar(
                              radius: 50.0,
                              backgroundColor: Color(0xffFBC1BD),
                              child: Image.asset("assets/images/figure3.png"),
                            ),
                            SizedBox(height: 15),
                            Text(
                              "Fish",
                              style: TextStyle(color: AppColors.secondryColor, fontSize: 20),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            SizedBox(height: 28),
                            CircleAvatar(
                              radius: 50.0,
                              backgroundColor: Color(0xffFFE299),
                              child: Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Image.asset("assets/images/figure4.png"),
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              "Sea Food",
                              style: TextStyle(color: AppColors.secondryColor, fontSize: 20),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            SizedBox(height: 28),
                            CircleAvatar(
                              radius: 50.0,
                              backgroundColor: Color(0xffD3E5C4),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset("assets/images/figure5.png"),
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              "Juice",
                              style: TextStyle(color: AppColors.secondryColor, fontSize: 20),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            SizedBox(height: 28),
                            CircleAvatar(
                              radius: 50.0,
                              backgroundColor: Color(0xffDAF2FC),
                              child: Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Image.asset("assets/images/figure6.png"),
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              "Egg & Milk",
                              style: TextStyle(color: AppColors.secondryColor, fontSize: 20),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            SizedBox(height: 28),
                            CircleAvatar(
                              radius: 50.0,
                              backgroundColor: Color(0xffFFDEF6),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset("assets/images/figure7.png"),
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              "Ice cream",
                              style: TextStyle(color: AppColors.secondryColor, fontSize: 20),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            SizedBox(height: 28),
                            CircleAvatar(
                              radius: 50.0,
                              backgroundColor: Color(0xffFECA97),
                              child: Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Image.asset("assets/images/figure8.png"),
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              "Cake",
                              style: TextStyle(color: AppColors.secondryColor, fontSize: 20),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            SizedBox(height: 28),
                            CircleAvatar(
                              radius: 50.0,
                              backgroundColor: Color(0xffEDD0FF),
                              child: Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Image.asset("assets/images/figure1.png"),
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              "Fruits",
                              style: TextStyle(color: AppColors.secondryColor, fontSize: 20),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            SizedBox(height: 28),
                            CircleAvatar(
                              radius: 50.0,
                              backgroundColor: Color(0xffFFD9BA),
                              child: Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Image.asset("assets/images/figure2.png"),
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              "Vegetables",
                              style: TextStyle(color: AppColors.secondryColor, fontSize: 20),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            SizedBox(height: 28),
                            CircleAvatar(
                              radius: 50.0,
                              backgroundColor: Color(0xffFACCCC),
                              child: Image.asset(
                                "assets/images/figure11.png",
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              "Meat",
                              style: TextStyle(color: AppColors.secondryColor, fontSize: 20),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
