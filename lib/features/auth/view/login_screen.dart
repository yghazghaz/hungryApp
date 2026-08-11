import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/shared/custom_text.dart';
import 'package:hungry_app/shared/custom_text_field.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController passController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  LoginScreen({super.key});
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: AppColor.primary,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  SizedBox(height: 100),
                  SvgPicture.asset('assets/logo.svg'),
                  SizedBox(height: 10),
                  CustomText(
                    text: 'Welcome Back',
                    color: Colors.white,
                    size: 20,
                    weight: .w400,
                  ),
                  SizedBox(height: 30),

                  CustomTextField(
                    text: 'Email Address',
                    isPass: false,
                    controller: emailController,
                  ),
                  SizedBox(height: 40),
                  CustomTextField(
                    text: "password",
                    isPass: true,
                    controller: passController,
                  ),

                  SizedBox(height: 40),
                  GestureDetector(
                    onTap: () {
                      if (formKey.currentState!.validate()) {}
                    },
                    child: Container(
                      height: 50,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: CustomText(
                          text: "Login",
                          color: AppColor.primary,
                          size: 15,
                          weight: .w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
