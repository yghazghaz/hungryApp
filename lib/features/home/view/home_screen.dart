import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/features/home/widgets/header.dart';
import 'package:hungry_app/features/home/widgets/search_field.dart';
import 'package:hungry_app/features/product_details/view/product_details.dart';
import 'package:hungry_app/shared/custom_text.dart';

import '../widgets/card_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> categories = [
    "All",
    "Combo",
    "Slider",
    "Classic",
    "sdffffffffffffffffffffffff",
  ];
  int selectedCat = 0;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: Colors.white,
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                      UserHeader(),
                      SizedBox(height: 20),
                      SearchField(),
                      SizedBox(height: 20),
                      SingleChildScrollView(
                        physics: BouncingScrollPhysics(),
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(categories.length, (index) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedCat = index;
                                });
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 3,
                                ),
                                margin: EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 3,
                                      color: Colors.grey.shade500,
                                      blurStyle: BlurStyle.normal,
                                      offset: Offset(-2, 6),
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(20),
                                  color: selectedCat == index
                                      ? AppColor.primary
                                      : Color(0xffEFF1F3),
                                ),
                                child: CustomText(
                                  text: categories[index],
                                  color: selectedCat == index
                                      ? Colors.white
                                      : Colors.black,
                                  size: 18,
                                  weight: .w500,
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsetsGeometry.symmetric(
                  vertical: 20,
                  horizontal: 10,
                ),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetails(),
                          ),
                        );
                      },
                      child: CardItem(
                        image: 'assets/test.png',
                        title: 'Cheeseburger',
                        subtitle: "Wendy's Burger",
                        rate: '4.8',
                      ),
                    );
                  }),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 10,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
