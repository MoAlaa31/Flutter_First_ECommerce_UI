import 'package:flutter/material.dart';
import 'package:mobile_test/cores/resources/app_colors.dart';
import 'package:simple_shadow/simple_shadow.dart';

class CartItem_ extends StatefulWidget {
  final String cartImage;
  final String cartName;
  final String cartPrice;
  const CartItem_({
    super.key,
    required this.cartImage,
    required this.cartName,
    required this.cartPrice,
  });

  @override
  State<CartItem_> createState() => _CartItem_State();
}

class _CartItem_State extends State<CartItem_> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.endToStart,
      background: Container(
        padding: EdgeInsets.only(right: 16),
        alignment: Alignment.centerRight,
        color: Color(0xffA42B32),
        child: Icon(Icons.delete, color: Colors.white,),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: ListTile(
              leading: SimpleShadow(
                opacity: 0.5, // Shadow intensity
                color: Colors.black, // Shadow color
                offset: Offset(5, 5), // Shadow position
                sigma: 7,
                child: Image.asset(widget.cartImage, width: 61, height: 61,),
              ),
              title: Text(
                widget.cartName,
                style: TextStyle(
                  color: AppColors.secondryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 10, left: 25),
                child: Row(
                  // spacing: 50,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50.0),
                        color: Color(0xffF4F4F4),
                      ),
                      width: 98,
                      child: Padding(
                        padding: const EdgeInsets.all(2.47),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  if(counter <= 0){
                                    return;
                                  }
                                  counter--;
                                });
                              },
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 12.355,
                                child: Icon(
                                  Icons.remove,
                                  color: AppColors.secondryColor,
                                  size: 25,
                                ),
                              ),
                            ),
                            Text(
                              "$counter",
                              style: TextStyle(
                                color: AppColors.secondryColor,
                                fontSize: 18,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  counter++;
                                });
                              },
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 12.355,
                                child: Icon(
                                  Icons.add,
                                  color: AppColors.secondryColor,
                                  size: 25,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text: "\$${widget.cartPrice} ",
                        style: TextStyle(
                          color: AppColors.secondryColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                        ),
                        children: [
                          TextSpan(text: "kg", style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Divider(
            thickness: 1,
          )
        ],
      ),
    );
  }
}

