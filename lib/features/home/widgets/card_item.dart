import 'package:flutter/material.dart';
import 'package:hungry_app/core/constants/app_color.dart';

import '../../../shared/custom_text.dart';

class CardItem extends StatelessWidget {
  CardItem({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.rate,
  });

  String image;
  String title;
  String subtitle;
  String rate;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Image.asset(image, width: 150),
            CustomText(
              text: title,
              color: Colors.black,
              size: 20,
              weight: .bold,
            ),

            CustomText(
              text: subtitle,
              color: Colors.black,
              size: 18,
              weight: .w600,
            ),
            Row(
              children: [
                Text("⭐"),
                CustomText(
                  text: rate,
                  color: Colors.black,
                  size: 18,
                  weight: .w600,
                ),
                Spacer(),
                Icon(Icons.favorite, color: AppColor.primary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
