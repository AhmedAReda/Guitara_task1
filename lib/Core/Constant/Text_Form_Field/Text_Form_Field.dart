import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../Colors/Colors.dart';
import '../Fonts/Fonts.dart';
import '../Responsive/Responsive.dart';

class CustomTextFormField extends StatefulWidget {
  final String hintText;
  final String? prefixImage;
  final void Function()? onTap;
  final TextInputType keyboardType;
  final bool readOnly;
  final String? Function(String?)? onChanged;
  final TextEditingController? myController;
  final String? Function(String?)? validator;

  const CustomTextFormField(
      {super.key,
        required this.hintText,
        this.prefixImage,
        this.onChanged,
        this.myController,
        this.validator,
        required this.keyboardType,
        this.onTap,
        this.readOnly = false});

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late FocusNode _focusNode;
  bool isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();

    _focusNode.addListener(() {
      setState(() {
        isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 8,
        ),
        SizedBox(
          width: screenWidth(context),
          child: Text(
            widget.hintText,
            style: smallBlackColor,
            textAlign: TextAlign.start,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 5, right: 5),
          child: SizedBox(
            width: screenWidth(context),
            child: TextFormField(
              // autovalidateMode: AutovalidateMode.onUserInteraction,
              readOnly: widget.readOnly,
              onTap: widget.onTap,
              focusNode: _focusNode,
              keyboardType: widget.keyboardType,
              validator: widget.validator,
              onChanged: widget.onChanged,
              controller: widget.myController,
              style: smallBlackColor,
              cursorColor: blueColor,
              cursorOpacityAnimates: true,

              inputFormatters: widget.keyboardType == TextInputType.phone
                  ? [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(11),
              ]
                  : null,

              minLines:
              widget.keyboardType == TextInputType.multiline ? 1 : null,
              maxLines: widget.keyboardType == TextInputType.multiline ? 5 : 1,

              decoration: InputDecoration(
                prefixIcon: widget.prefixImage != null
                    ? Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Image(
                    image: AssetImage("images/${widget.prefixImage}"),
                    color: isFocused ? blueColor : blackColor,
                    height: screenHeight(context) * 0.001,
                    width: screenWidth(context) * 0.01,
                    fit: BoxFit.contain,
                  ),
                )
                    : null,
                prefixIconColor: blackColor,
                hintText: widget.hintText,
                hintStyle:
                isFocused ? verySmallBlueColor : verySmallBlackColor,
                fillColor: Theme.of(context).scaffoldBackgroundColor,
                filled: true,
                contentPadding: const EdgeInsets.all(10),
                focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(width: 1.5, color: blueColor),
                    borderRadius: BorderRadius.all(
                      Radius.circular(10),
                    )),
                border: const OutlineInputBorder(
                    borderSide: BorderSide(width: 1.5, color: blueColor),
                    borderRadius: BorderRadius.all(
                      Radius.circular(10),
                    )),
                enabledBorder: const OutlineInputBorder(
                    borderSide: BorderSide(width: 1.5, color: blackColor),
                    borderRadius: BorderRadius.all(
                      Radius.circular(10),
                    )),
                errorBorder: const OutlineInputBorder(
                    borderSide: BorderSide(width: 1.5, color: Colors.red),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                focusedErrorBorder: const OutlineInputBorder(
                    borderSide: BorderSide(width: 1.5, color: Colors.red),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                errorStyle: const TextStyle(
                  color: Colors.red,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }
}

class CustomTextFormFieldPassword extends StatefulWidget {
  final String hintText;
  final TextEditingController myController;
  final String? Function(String?) validator;

  const CustomTextFormFieldPassword(
      {super.key,
        required this.hintText,
        required this.myController,
        required this.validator});

  @override
  State<CustomTextFormFieldPassword> createState() =>
      _CustomTextFormFieldPasswordState();
}

class _CustomTextFormFieldPasswordState
    extends State<CustomTextFormFieldPassword> {
  bool iconEye = true;
  late FocusNode _focusNode;
  bool isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();

    _focusNode.addListener(() {
      setState(() {
        isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // const SizedBox(
        //   height: 8,
        // ),

        SizedBox(
          width: screenWidth(context),
          child: Text(
            widget.hintText,
            style: smallBlackColor,
            textAlign: TextAlign.start,
          ),
        ),

        const SizedBox(
          height: 8,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 5, right: 5),
          child: SizedBox(
            width: screenWidth(context),
            child: TextFormField(
              focusNode: _focusNode,
              keyboardType: TextInputType.text,
              validator: widget.validator,
              controller: widget.myController,
              obscureText: iconEye,
              style: smallBlackColor,
              cursorColor: blueColor,
              cursorOpacityAnimates: true,
              decoration: InputDecoration(
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Image(
                    image: const AssetImage("images/shield.png"),
                    color: isFocused ? blueColor : blackColor,
                    height: screenHeight(context) * 0.001,
                    width: screenWidth(context) * 0.01,
                    fit: BoxFit.contain,
                  ),
                ),
                prefixIconColor: blackColor,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      iconEye = !iconEye;
                    });
                  },
                  icon: iconEye
                      ? Icon(
                    Icons.visibility_off_outlined,
                    //size: 30,
                    color: isFocused ? blueColor : blackColor,
                  )
                      : Icon(
                    Icons.visibility_outlined,
                    //size: 30,
                    color: isFocused ? blueColor : blackColor,
                  ),
                ),
                hintText: widget.hintText,
                hintStyle:
                isFocused ? verySmallBlueColor : verySmallBlackColor,
                fillColor: Theme.of(context).scaffoldBackgroundColor,
                filled: true,
                contentPadding: const EdgeInsets.all(10),
                focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(width: 1.5, color: blueColor),
                    borderRadius: BorderRadius.all(
                      Radius.circular(10),
                    )),
                border: const OutlineInputBorder(
                    borderSide: BorderSide(width: 1.5, color: blueColor),
                    borderRadius: BorderRadius.all(
                      Radius.circular(10),
                    )),
                enabledBorder: const OutlineInputBorder(
                    borderSide: BorderSide(width: 1.5, color: blackColor),
                    borderRadius: BorderRadius.all(
                      Radius.circular(10),
                    )),
                errorBorder: const OutlineInputBorder(
                    borderSide: BorderSide(width: 1.5, color: Colors.red),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                focusedErrorBorder: const OutlineInputBorder(
                    borderSide: BorderSide(width: 1.5, color: Colors.red),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                errorStyle: const TextStyle(
                  color: Colors.red,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
      ],
    );
  }
}
