import 'package:flutter/material.dart';
import '../Colors/Colors.dart';
import '../Fonts/Fonts.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final TextStyle titleStyle;
  final bool showBackButton;
  final void Function()? onClick;

  const MainAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.onClick,
    this.titleStyle = bigBlackColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: showBackButton
          ? GestureDetector(
              onTap: onClick ?? () => Navigator.of(context).pop(),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: blueColor,
                  ),
                  child: const Icon(Icons.arrow_back_ios_sharp,
                      size: 18, color: whiteColor),
                ),
              ),
            )
          : const SizedBox(),
      actions: [Container()],
      title: Text(
        title,
        style: titleStyle,
      ),
      centerTitle: true,
      backgroundColor: whiteColor,
      foregroundColor: whiteColor,
      surfaceTintColor: whiteColor,
      elevation: 0,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
