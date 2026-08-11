import 'package:flutter/material.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/features/product_details/widgets/slider.dart';
import 'package:hungry_app/features/product_details/widgets/topping_card.dart';
import 'package:hungry_app/shared/custom_button.dart';
import 'package:hungry_app/shared/custom_text.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            DetailsSlider(),

            CustomText(
              text: "Toppings",
              color: AppColor.primary,
              size: 20,
              weight: .w400,
            ),

            Container(
              width: 400,
              height: 130,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ToppingCard(),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            CustomText(
              text: "Side options",
              color: AppColor.primary,
              size: 20,
              weight: .w400,
            ),
            SizedBox(height: 10),
            Container(
              width: 400,
              height: 130,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ToppingCard(),
                  );
                },
              ),
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Column(
                  children: [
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
          ],
        ),
      ),
    );
  }
}
