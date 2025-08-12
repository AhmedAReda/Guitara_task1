import 'package:flutter/material.dart';
import 'package:guitara_task/Core/Constant/Fonts/Fonts.dart';

class CustomTabBar extends StatelessWidget {
  final List<String> tabs;
  final TabController controller;
  final double height;

  const CustomTabBar({
    super.key,
    required this.tabs,
    required this.controller,
    this.height = 48,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: Colors.transparent,
      child: TabBar(
        dividerColor: Colors.transparent,
        labelStyle: smallBlueColor.copyWith(fontFamily: 'Cairo'),
        unselectedLabelStyle: verySmallBlackColor.copyWith(fontFamily: 'Cairo'),
        controller: controller,
        indicatorColor: Colors.transparent,
        indicatorWeight: 1,
        tabs: tabs.map((e) => Tab(text: e)).toList(),
      ),
    );
  }
}
