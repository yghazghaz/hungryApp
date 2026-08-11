import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/app_color.dart';
import '../../../shared/custom_text.dart';

class UserHeader extends StatelessWidget {
  const UserHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: .start,
          children: [
            SvgPicture.asset(
              "assets/logo.svg",
              color: AppColor.primary,
              height: 35,
            ),
            CustomText(
              text: "Hello ,jooooo",
              color: Colors.grey.shade500,
              size: 16,
              weight: .w500,
            ),
          ],
        ),
        Spacer(),
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: AppColor.primary,
          ),
          child: Icon(Icons.person, size: 28, color: Colors.white),
        ),
      ],
    );
  }
}
