import 'package:flutter/material.dart';
import 'package:mobile_test/cores/resources/app_colors.dart';
import 'package:mobile_test/features/widgets/order_item.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});
  @override
  Widget build(BuildContext context) {
    List<String> orderList = ["345", "678", "437"];
    List<String> priceList = ["700", "452", "281"];
    List<String> statusList = ["Delivered", "Cancelled", "Delivered"];
    List<String> dateList = [
      "October 26, 2014",
      "October 14, 2016",
      "July 26, 2017",
    ];
    List<bool> colorList = [true, false, true];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text(
            "Orders",
            style: TextStyle(color: AppColors.primaryColor, fontSize: 24),
          ),
          bottom: TabBar(
            dividerColor: Colors.grey.shade300,
            indicatorColor: AppColors.primaryColor,
            indicatorSize: TabBarIndicatorSize.label,
            labelStyle: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              color: AppColors.primaryColor,
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              color: Color(0xff6D3805),
            ),
            tabs: <Widget>[
              Tab(text: "Ongoing"),
              Tab(text: "History"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView.builder(
              itemCount: orderList.length,
              itemBuilder: (context, index) => OrderItem(
                orderNumber: orderList[index],
                orderPrice: priceList[index],
                orderStatus: statusList[index],
                orderDate: dateList[index],
                isGreen: colorList[index],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
