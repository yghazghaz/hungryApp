import 'package:flutter/material.dart';

import '../../../core/constants/app_color.dart';
class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(20),
      color: Colors.white,
      elevation: 10,
      child: TextField(
        cursorColor: Colors.black,
        decoration: InputDecoration(
          hintText: "Search ...",
          prefixIcon: Icon(Icons.search, color: AppColor.primary),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(20),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(20),
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
