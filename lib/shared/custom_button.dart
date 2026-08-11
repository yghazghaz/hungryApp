import 'package:flutter/material.dart';

import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/shared/custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        color: AppColor.primary,
      ),
      width: 200,
      height: 70,

      child: Center(
        child: CustomText(
          text: "Add to cart",
          color: Colors.white,
          size: 20,
          weight: .w500,
        ),
      ),
    );
  }
}
