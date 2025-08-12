import 'package:flutter/material.dart';
import '../Colors/Colors.dart';

class ArrowBackButton extends StatefulWidget {
  const ArrowBackButton({super.key});

  @override
  State<ArrowBackButton> createState() => _ArrowBackButtonState();
}

class _ArrowBackButtonState extends State<ArrowBackButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          left: 5, right: 5
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                  color: whiteColor,
                  border: Border.all(
                      color: blueColor,
                      width: 1.5
                  ),
                  borderRadius: BorderRadiusDirectional.circular(8)),
              child: const Icon(
                Icons.arrow_back_ios_sharp,
                color: blueColor,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
