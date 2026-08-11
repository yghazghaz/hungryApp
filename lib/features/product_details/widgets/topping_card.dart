import 'package:flutter/material.dart';
import 'package:hungry_app/shared/custom_text.dart';

class ToppingCard extends StatelessWidget {
  const ToppingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 6,
            blurStyle: BlurStyle.normal,
            color: Colors.grey,
            offset: Offset(-5, 5),
          ),
        ],

        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
      ),
      width: 95,
      height: 110,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(19),
            ),
            child: Image.asset("assets/tomato.png", width: 10, height: 10),
            width: 95,
            height: 71,
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: .spaceEvenly,
            crossAxisAlignment: .center,
            children: [
              CustomText(
                text: "Tomato",
                color: Colors.white,
                size: 15,
                weight: .w400,
              ),
              Container(
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.red,
                ),

                child: Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
