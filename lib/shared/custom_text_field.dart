import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.text,
    required this.isPass,
    required this.controller,
  });
  final String text;
  final bool isPass;
  final TextEditingController controller;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool obscureText;

  @override
  void initState() {
    obscureText = widget.isPass;
    super.initState();
  }

  //final String Function(String) validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: (value) {
        if (value!.isEmpty) {
          return "please fill ${widget.text} ";
        }
        null;
      },
      obscureText: obscureText,
      textAlign: TextAlign.left,
      cursorColor: Colors.black,
      decoration: InputDecoration(
        suffixIcon: GestureDetector(
          onTap: () {
            setState(() {
              obscureText = !obscureText;
            });
          },
          child: !widget.isPass
              ? SizedBox.shrink()
              : obscureText
              ? Icon(Icons.remove_red_eye)
              : Icon(CupertinoIcons.eye_slash_fill),
        ),
        hintText: widget.text,
        hintStyle: TextStyle(
          color: Colors.black87,
          fontSize: 20,
          fontWeight: .w400,
        ),

        fillColor: Colors.white,
        filled: true,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black),
          borderRadius: BorderRadius.circular(10),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
