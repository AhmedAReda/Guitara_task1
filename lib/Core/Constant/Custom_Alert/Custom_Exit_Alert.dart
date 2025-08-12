import 'package:flutter/material.dart';
import '../Colors/Colors.dart';
import '../Fonts/Fonts.dart';
import '../Responsive/Responsive.dart';

class CustomExitAlert {
  final BuildContext context;
  final String title;
  final Widget? content;
  final VoidCallback onConfirm;
  final String? confirmText;
  final String? cancelText;

  CustomExitAlert({
    required this.context,
    required this.title,
    required this.onConfirm,
    this.content,
    this.confirmText,
    this.cancelText,
  });

  Future<bool> show() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: whiteColor,
          title: Text(
            title,
            textAlign: TextAlign.center,
            style: smallBlackColor,
          ),
          content: content,
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    onConfirm();
                    Navigator.of(context).pop(true);
                  },
                  child: Container(
                    width: screenWidth(context) * 0.25,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: blueColor,
                    ),
                    child: Text(
                      confirmText ?? "نعم",
                      style: smallWhiteColor,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(false),
                  child: Container(
                    width: screenWidth(context) * 0.25,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: redColor,
                    ),
                    child: Text(
                      cancelText ?? "لا",
                      style: smallWhiteColor,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );

    return result ?? false;
  }
}
