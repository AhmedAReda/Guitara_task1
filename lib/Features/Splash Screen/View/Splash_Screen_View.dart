import 'package:flutter/material.dart';
import '../../../Core/Constant/Colors/Colors.dart';
import '../../../Core/Constant/Responsive/Responsive.dart';
import '../../../Core/My_Services/My_Services.dart';
import '../Cubit/Splash_Screen_Cubit.dart';

class SplashScreenView extends StatefulWidget {
  const SplashScreenView({super.key});

  @override
  State<SplashScreenView> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView>
    with TickerProviderStateMixin {
  late final SplashScreenCubit splashCubit;
  late final Animation<double> _animation;
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..forward();

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.fastOutSlowIn,
    );

    splashCubit = SplashScreenCubit(myServices: MyServices());
    splashCubit.decideNextRoute();

    splashCubit.stream.listen((route) {
      if (route.isNotEmpty && mounted) {
        Navigator.pushReplacementNamed(context, route);
      }
    });
  }

  @override
  void dispose() {
    splashCubit.close();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blueColor,
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: screenHeight(context) * 0.1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: _animation,
                    child: Image(
                      image: const AssetImage("images/live-streaming.png"),
                      fit: BoxFit.contain,
                      width: screenWidth(context) * 0.2,
                      color: whiteColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
