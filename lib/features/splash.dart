import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hungry_app/core/constants/app_color.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary,
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 250),

            SvgPicture.asset('assets/logo.svg'),
            Spacer(),
            Image.asset("assets/splash_photo.png"),
          ],
        ),
      ),
    );
  }
}
