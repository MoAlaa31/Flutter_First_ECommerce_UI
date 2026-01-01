import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_test/features/home_nav/Categories/view.dart';
import 'package:mobile_test/cores/resources/app_colors.dart';
import 'package:mobile_test/cores/resources/app_images.dart';
import 'package:mobile_test/features/home_nav/Profile/view.dart';
import 'package:mobile_test/features/home_nav/Shop/view.dart';
import 'package:mobile_test/features/home_nav/cart/view.dart';
import 'package:mobile_test/features/home_nav/orders/view.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;
  static const List<Widget> _widgetOptions = <Widget>[
    ShopPage(),
    Categoriespage(
      showBackButton: false,
    ),
    CartScreen(),
    OrderScreen(),
    ProfilePage()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(currentIndex),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 12,),
            SingleChildScrollView(
              child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                elevation: 0,
                selectedFontSize: 16,
                unselectedFontSize: 12,

                onTap: (value){
                  setState(() {
                    currentIndex = value;
                  });
                },

                currentIndex: currentIndex,
                selectedItemColor: AppColors.primaryColor,
                unselectedItemColor: AppColors.secondryColor,
                items: [
                  BottomNavigationBarItem(icon: SvgPicture.asset(
                    AppImages.homeIcon,
                    colorFilter: ColorFilter.mode(
                      (currentIndex == 0) ? AppColors.primaryColor : AppColors.secondryColor,
                      BlendMode.srcIn,
                    ),
                  ), label: "Shop"),
                  BottomNavigationBarItem(icon: SvgPicture.asset(
                      AppImages.exploreIcon,
                      colorFilter: ColorFilter.mode(
                        (currentIndex == 1) ? AppColors.primaryColor : AppColors.secondryColor,
                        BlendMode.srcIn,
                      ),
                  ), label: "Explore"
                  ),
                  BottomNavigationBarItem(icon: SvgPicture.asset(
                      AppImages.cartIcon,
                      colorFilter: ColorFilter.mode(
                        (currentIndex == 2) ? AppColors.primaryColor : AppColors.secondryColor,
                        BlendMode.srcIn,
                      ),
                    ),label: "Cart"),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.card_travel_sharp),
                    label: "Orders"
                  ),
                  BottomNavigationBarItem(icon: SvgPicture.asset(
                    AppImages.userIcon,
                    colorFilter: ColorFilter.mode(
                        (currentIndex == 4) ? AppColors.primaryColor : AppColors.secondryColor,
                      BlendMode.srcIn,
                    ),
                  ), label: "Profile"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
