import 'package:flutter/material.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/shared/custom_button.dart';
import 'package:hungry_app/shared/custom_text.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 80),
                  Column(
                    children: List.generate(4, (index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Column(
                                  children: [
                                    Image.asset("assets/test.png", width: 100),
                                    Text(
                                      "Hamburger ",
                                      style: TextStyle(
                                        fontWeight: .bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      "Hamburger ",
                                      style: TextStyle(
                                        fontWeight: .w400,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 50),
                              Container(
                                width: 150,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0,
                                    vertical: 20,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: .center,
                                    children: [
                                      Row(
                                        mainAxisAlignment: .spaceBetween,
                                        children: [
                                          Container(
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              color: AppColor.primary,
                                            ),
                                            child: Column(
                                              children: [
                                                Icon(
                                                  Icons.minimize,
                                                  color: Colors.white,
                                                ),
                                                SizedBox(height: 10),
                                              ],
                                            ),
                                          ),

                                          Text(
                                            "1",
                                            style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: .bold,
                                            ),
                                          ),

                                          Container(
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              color: AppColor.primary,
                                            ),
                                            child: Icon(
                                              Icons.add,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 30),
                                      Container(
                                        width: 154,
                                        height: 43,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            50,
                                          ),
                                          color: AppColor.primary,
                                        ),
                                        child: Center(
                                          child: Text(
                                            'Remove',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 15,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 3,
                                blurStyle: BlurStyle.normal,
                                color: Colors.grey,
                                offset: Offset(-1, 1),
                              ),
                            ],
                          ),

                          width: double.infinity,
                          height: 185,
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: 100),
                ],
              ),
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                color: Colors.white,
                height: 90,
                child: Row(
                  children: [
                    Column(
                      children: [
                        SizedBox(height: 10),
                        CustomText(
                          text: "Total",
                          color: Colors.black,
                          size: 20,
                          weight: .normal,
                        ),
                        CustomText(
                          text: "10.5 \$",
                          color: AppColor.primary,
                          size: 30,
                          weight: .normal,
                        ),
                      ],
                    ),
                    Spacer(),
                    CustomButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
