import 'package:flutter/material.dart';
import 'package:guitara_task/Features/Start_Stream/View/Start_Stream_View.dart';
import 'Core/App_Route/App_Route.dart';
import 'Features/Splash Screen/View/Splash_Screen_View.dart';
import 'Features/Test.dart';

class App_Router {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case "/":
        return MaterialPageRoute(builder: (_) => const SplashScreenView());

      // case AppRoute.onBoarding:
      //   return MaterialPageRoute(
      //     builder: (context) => BlocProvider(
      //       create: (_) => OnboardingCubit(context.read<MyServices>()),
      //       child: const OnboardingView(),
      //     ),
      //   );

      case AppRoute.startStream:
        return MaterialPageRoute(builder: (_) => const StartStreamView());

      case AppRoute.test:
        return MaterialPageRoute(builder: (_) => const TestView());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text("No route defined for ${settings.name}")),
          ),
        );
    }
  }
}
