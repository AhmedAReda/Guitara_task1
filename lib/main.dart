import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'App_Router.dart';
import 'Core/Constant/Colors/Colors.dart';
import 'Core/Constant/Flushbar/Flushbar_Service.dart';
import 'Core/My_Services/My_Services.dart';
import 'Core/Network/Crud/Crud.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final myServices = await MyServices().init();
  await myServices.handleFirstRun();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'Language/Localization',
      fallbackLocale: const Locale('ar'),
      startLocale: Locale(myServices.sharedPreferences.getString('lang') ?? 'ar'),
      saveLocale: true,
      child: MyApp(myServices: myServices),
    ),
  );
}

class MyApp extends StatelessWidget {
  final MyServices myServices;

  const MyApp({super.key, required this.myServices});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<MyServices>.value(value: myServices),
        RepositoryProvider<Crud>(create: (_) => Crud()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        builder: (_, __) => MaterialApp(
          navigatorKey: FlushbarService.navigatorKey,
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: backGroundColor,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            splashFactory: NoSplash.splashFactory,
            textSelectionTheme: TextSelectionThemeData(
              cursorColor: blueColor,
              selectionColor: blueColor.withOpacity(0.4),
              selectionHandleColor: blueColor,
            ),
          ),
          locale: context.locale,
          supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,
          debugShowCheckedModeBanner: false,
          onGenerateRoute: App_Router.generateRoute,
          initialRoute: "/",
        ),
      ),
    );
  }
}
