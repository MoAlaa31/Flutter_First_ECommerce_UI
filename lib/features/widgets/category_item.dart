import 'package:flutter/material.dart';
import 'package:mobile_test/cores/resources/app_colors.dart';

  class CategoryItem extends StatelessWidget {
  final Color color;
  final String image;
  final String name;
  const CategoryItem({super.key,required this.color ,required this.image ,required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 28),
        CircleAvatar(
          radius: 50.0,
          backgroundColor: color,
          child: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Image.asset("assets/images/$image.png"),
          ),
        ),
        SizedBox(height: 15),
        Text(
          name,
          style: TextStyle(color: AppColors.secondryColor, fontSize: 20),
        ),
      ],
    );
  }
}
