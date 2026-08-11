import 'package:flutter/material.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/features/auth/view/profile_screen.dart';
import 'package:hungry_app/features/cart/view/cart_screen.dart';
import 'package:hungry_app/features/home/view/home_screen.dart';
import 'package:hungry_app/features/orderHiistory/order_screen.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  late List<Widget> screens;
  late PageController pageController;
  int currantScreen = 0;

  @override
  void initState() {
    super.initState();
    screens = [HomeScreen(), CartScreen(), OrderScreen(), ProfileScreen()];
    pageController = PageController(initialPage: currantScreen);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColor.primary,
        fixedColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        currentIndex: currantScreen,
        onTap: (value) {
          setState(() {
            currantScreen = value;
            pageController.jumpToPage(currantScreen);
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.fastfood), label: "home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "cart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: "order"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "profile"),
        ],
      ),
      body: PageView(
        physics: NeverScrollableScrollPhysics(),
        controller: pageController,
        children: screens,
        onPageChanged: (value) {
          setState(() {
            currantScreen = value;
          });
        },
      ),
    );
  }
}
