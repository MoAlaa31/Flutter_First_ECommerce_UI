import 'package:flutter/material.dart';
import 'package:mobile_test/cores/resources/app_colors.dart';
import 'package:mobile_test/cores/resources/app_images.dart';
import 'package:mobile_test/features/home_nav/Categories/view.dart';
import 'package:mobile_test/features/widgets/category_item.dart';
import 'package:mobile_test/features/widgets/deal_item.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Color> colorList = [
      Color(0xffEDD0FF),
      Color(0xffFFD9BA),
      Color(0xffFACCCC),
      Color(0xffEDD0FF),
      Color(0xffFFD9BA),
      Color(0xffFACCCC),
    ];

    List<String> imageList = ["figure1", "figure2", "figure11","figure1", "figure2", "figure11"];

    List<String> nameList = ["Fruits", "Vegetables", "Meat", "Fruits", "Vegetables", "Meat"];
    List<String> name2List = ["Red Apple", "Orginal Bana.", "Avocado", "Salmon"];
    List<String> image2List = ["fruit1", "fruit2", "fruit3","fruit4"];
    List<String> priceList = ["4.99", "5.99", "24", "50"];


    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                children: [
                  Image.asset(AppImages.homeImage),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Categories",
                        style: TextStyle(
                          color: AppColors.secondryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      GestureDetector(
                        onTap: (){
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) {
                                return Categoriespage(
                                  showBackButton: true,
                                );
                              },
                            ),
                          );
                        },
                        child: Text(
                          "See All",
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w400,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      itemCount: nameList.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (c, index) => Row(
                        children: [
                          CategoryItem(
                            color: colorList[index],
                            image: imageList[index],
                            name: nameList[index],
                          ),
                          SizedBox(width: 16),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Popular deals",
                        style: TextStyle(
                          color: AppColors.secondryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      Text(
                        "See All",
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      itemCount: name2List.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (c, index) => Row(
                        children: [
                          DealItem(
                            name: name2List[index],
                            image: image2List[index],
                            price: priceList[index],
                          ),
                          SizedBox(width: 16),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
