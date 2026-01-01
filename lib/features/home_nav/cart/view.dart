import 'package:flutter/material.dart';
import 'package:mobile_test/cores/resources/app_colors.dart';
import 'package:mobile_test/features/widgets/cart_item.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> imageList = [
      "assets/images/fruit1.png",
      "assets/images/fruit2.png",
      "assets/images/fruit3.png",
      "assets/images/fruit4.png",
    ];
    List<String> nameList = [
      "Red Apple",
      "Orginal Banana",
      "Avocado Bowl",
      "Salmon",
    ];
    List<String> priceList = ["4.99", "5.99", "24", "50"];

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
          "Cart",
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: nameList.length,
              itemBuilder: (c, index) => CartItem_(
                cartImage: imageList[index],
                cartName: nameList[index],
                cartPrice: priceList[index],
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                    ),
                    child: Text(
                      "CheckOut",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
