import 'package:flutter/material.dart';
import '../Core/Constant/Fonts/Fonts.dart';

class TestView extends StatefulWidget {
  const TestView({super.key});

  @override
  State<TestView> createState() => _TestViewState();
}

class _TestViewState extends State<TestView> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text("Test Page",style: bigstBlackColor,),
      ),
    );
  }
}
