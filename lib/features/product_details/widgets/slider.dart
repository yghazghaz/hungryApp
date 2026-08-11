import 'package:flutter/material.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/shared/custom_text.dart';

class DetailsSlider extends StatefulWidget {
  const DetailsSlider({super.key});

  @override
  State<DetailsSlider> createState() => _DetailsSliderState();
}

class _DetailsSliderState extends State<DetailsSlider> {
  double _sliderValue = 5;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 140,
          height: 250,
          child: Image.asset("assets/details.png"),
        ),

        Column(
          children: [
            CustomText(
              text:
                  "Customize Your\n Burger to Your Tastes.\n UltimateExperience",
              color: Colors.black,
              size: 15,
              weight: .w500,
            ),
            Slider(
              min: 1,
              max: 10,
              value: _sliderValue,
              inactiveColor: Colors.grey.shade400,
              activeColor: AppColor.primary,
              onChanged: (value) {
                setState(() {
                  _sliderValue = value;
                });
              },
            ),

            Row(
              mainAxisAlignment: .spaceAround,
              children: [
                Text("🥶", style: TextStyle(fontSize: 20)),
                SizedBox(width: 100),
                Text("🌶️", style: TextStyle(fontSize: 20)),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
