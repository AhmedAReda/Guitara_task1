import 'package:flutter/material.dart';
import '../Colors/Colors.dart';
import '../Fonts/Fonts.dart';
import '../Responsive/Responsive.dart';

class MainButton extends StatefulWidget {
  final String nameButton;
  final Color buttonColor;
  final TextStyle textButtonStyle;
  final void Function()? onClick;

  const MainButton(
      {super.key,
      required this.nameButton,
      this.onClick,
      this.buttonColor = blueColor,
      this.textButtonStyle = mediumWhiteColor});

  @override
  State<MainButton> createState() => _MainButtonState();
}

class _MainButtonState extends State<MainButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, right: 5),
      child: Container(
        width: screenWidth(context),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: widget.buttonColor,
        ),
        child: MaterialButton(
          elevation: 0.0,
          visualDensity: VisualDensity.comfortable,
          splashColor: widget.buttonColor.withOpacity(0),
          padding: const EdgeInsets.all(15),
          shape: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: widget.buttonColor, width: 1.5)),
          onPressed: widget.onClick,
          child: Text(
            widget.nameButton,
            style: widget.textButtonStyle,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

class SecondButton extends StatefulWidget {
  final String nameButton;
  final void Function()? onClick;

  const SecondButton({super.key, required this.nameButton, this.onClick});

  @override
  State<SecondButton> createState() => _SecondButtonState();
}

class _SecondButtonState extends State<SecondButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, right: 5),
      child: Container(
        width: screenWidth(context),
        // height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          // color: blueColor,
        ),
        child: MaterialButton(
          elevation: 0.0,
          visualDensity: VisualDensity.comfortable,
          splashColor: blueColor.withOpacity(0),
          padding: const EdgeInsets.all(15),
          shape: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: blueColor)),
          onPressed: widget.onClick,
          child: Text(
            widget.nameButton,
            style: mediumBlueColor,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
