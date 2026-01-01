import 'package:flutter/material.dart';
import 'package:mobile_test/cores/resources/app_colors.dart';

class OrderItem extends StatelessWidget {
  final String orderNumber;
  final String orderPrice;
  final String orderStatus;
  final String orderDate;
  final bool isGreen;

  const OrderItem({
    super.key,
    required this.orderNumber,
    required this.orderPrice,
    required this.orderStatus,
    required this.orderDate,
    this.isGreen = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.primaryColor,
              radius: 25,
              child: Icon(Icons.shopping_basket, color: Colors.white),
            ),
            title: Text(
              "Order #$orderNumber",
              style: TextStyle(
                color: AppColors.secondryColor,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            trailing: Text(
              "\$$orderPrice",
              style: TextStyle(
                color: AppColors.primaryColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  orderStatus,
                  style: TextStyle(
                    color: isGreen ? Color(0xff5EC401) : Colors.red,
                  ),
                ),
                Text(
                  orderDate,
                  style: TextStyle(color: AppColors.secondryColor),
                ),
              ],
            ),
          ),
        ),
        Divider(
          thickness: 1,
        )
      ],
    );
  }
}
