import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:guitara_task/Core/Constant/Fonts/Fonts.dart';

class FlushbarService {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  void showSnackbar({
    required String message,
    Color backgroundColor = Colors.red,
    Duration duration = const Duration(seconds: 3),
  }) {
    final context = navigatorKey.currentState?.overlay?.context;

    if (context == null) return;

    final isArabic = _isArabic(message);

    Flushbar(
      messageText: Text(
        message,
        style: verySmallWhiteColor.copyWith(fontSize: 12),
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      ),
      forwardAnimationCurve: Curves.decelerate,
      backgroundColor: backgroundColor,
      duration: duration,
      flushbarPosition: FlushbarPosition.TOP,
      reverseAnimationCurve: Curves.easeInOut,
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.only(left: 15, right: 15, top: 10),
      borderRadius: BorderRadius.circular(12),
      positionOffset: 20,
    ).show(context);
  }

  bool _isArabic(String text) {
    final arabicRegExp = RegExp(r'[\u0600-\u06FF]');
    return arabicRegExp.hasMatch(text);
  }
}
