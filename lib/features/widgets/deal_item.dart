import 'package:flutter/material.dart';
import 'package:mobile_test/cores/resources/app_colors.dart';

class DealItem extends StatelessWidget {
  final String price;
  final String image;
  final String name;
  const DealItem({super.key, required this.name, required this.image, required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 185,
      width: 160,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 15,
              offset: Offset(0, 8)
          ),
        ],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: Image.asset(
              "assets/images/$image.png",
              fit: BoxFit.contain,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                          fontSize: 15,
                          color: AppColors.secondryColor,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                    Text(
                      "1kg,price in g",
                      style: TextStyle(
                          fontSize: 12,
                          color: Color(0xff929292),
                          fontWeight: FontWeight.w400
                      ),
                    ),
                    Text(
                      "\$ $price",
                      style: TextStyle(
                          fontSize: 20,
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 60,
                  child: Column(
                    children: [
                      Spacer(),
                      CircleAvatar(
                        backgroundColor: Color(0xff3AA14C),
                        radius: 15,
                        child: Icon(
                          Icons.add_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
