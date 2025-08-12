import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:guitara_task/Core/Constant/Colors/Colors.dart';
import 'package:guitara_task/Core/Constant/Fonts/Fonts.dart';
import 'package:guitara_task/Core/Constant/Images/Images.dart';
import '../../../Core/Constant/Custom_Alert/Custom_Exit_Alert.dart';
import '../Cubit/BottomNavigation_Bar_Cubit.dart';
import '../Cubit/BottomNavigation_Bar_Logic_Helper.dart';
import '../Cubit/BottomNavigation_Bar_State.dart';

class BottomNavigationBarView extends StatefulWidget {
  const BottomNavigationBarView({super.key});

  @override
  State<BottomNavigationBarView> createState() =>
      _BottomNavigationBarViewState();
}

class _BottomNavigationBarViewState extends State<BottomNavigationBarView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BottomNavigationBarCubit>().changeTab(0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BottomNavigationBarCubit, BottomNavigationBarState>(
      listener: (context, state) {
        if (state is BottomNavigationBarTabChanged) {
          debugPrint("تم تغيير التبويب إلى: ${context.read<BottomNavigationBarCubit>().currentIndex}");
        }
      },
      builder: (context, state) {
        final cubit = context.read<BottomNavigationBarCubit>();
        final screens = BottomNavigationBarLogicHelper.screens;

        return WillPopScope(
          onWillPop: () {
            return CustomExitAlert(
              context: context,
              title: "Do you want to exit the application?".tr(),
              confirmText: "yes".tr(),
              cancelText: "no".tr(),
              onConfirm: () => exit(0),
            ).show();
          },
          child: Scaffold(
            body: screens[cubit.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: cubit.currentIndex,
              onTap: cubit.changeTab,
              backgroundColor: whiteColor,
              iconSize: 26,
              selectedItemColor: blueColor,
              unselectedItemColor: blackColor,
              unselectedLabelStyle: verySmallBlackColor.copyWith(fontSize: 12),
              selectedLabelStyle: verySmallBlueColor,
              items: [
                BottomNavigationBarItem(
                  icon: LocalImageIcon(
                    localImageIconPath: "home-agreement (2).png",
                    widthImage: 0.1,
                    heightImage: 0.028,
                    colorIcon:
                    cubit.currentIndex == 0 ? blueColor : blackColor,
                  ),
                  label: 'الرئيسية',
                ),
                BottomNavigationBarItem(
                  icon: LocalImageIcon(
                    localImageIconPath: "app.png",
                    widthImage: 0.1,
                    heightImage: 0.028,
                    colorIcon:
                    cubit.currentIndex == 1 ? blueColor : blackColor,
                  ),
                  label: 'الاقسام',
                ),
                BottomNavigationBarItem(
                  icon: LocalImageIcon(
                    localImageIconPath: "setting-bulb.png",
                    widthImage: 0.1,
                    heightImage: 0.028,
                    colorIcon:
                    cubit.currentIndex == 2 ? blueColor : blackColor,
                  ),
                  label: 'الاعدادات',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}



// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:wasil_2025/Core/Constant/Colors/Colors.dart';
// import 'package:wasil_2025/Core/Constant/Fonts/Fonts.dart';
// import 'package:wasil_2025/Core/Constant/Images/Images.dart';
// import '../../../Core/Constant/Custom_Alert/Custom_Exit_Alert.dart';
// import '../Cubit/BottomNavigation_Bar_Cubit.dart';
// import '../Cubit/BottomNavigation_Bar_Logic_Helper.dart';
// import '../Cubit/BottomNavigation_Bar_State.dart';
//
// class BottomNavigationBarView extends StatefulWidget {
//   const BottomNavigationBarView({super.key});
//
//   @override
//   State<BottomNavigationBarView> createState() =>
//       _BottomNavigationBarViewState();
// }
//
// class _BottomNavigationBarViewState extends State<BottomNavigationBarView> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<BottomNavigationBarCubit>().changeTab(0);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<BottomNavigationBarCubit, BottomNavigationBarState>(
//       builder: (context, state) {
//         final cubit = context.read<BottomNavigationBarCubit>();
//         final screens = BottomNavigationBarLogicHelper.screens;
//
//         return WillPopScope(
//           onWillPop: () {
//             return CustomExitAlert(
//               context: context,
//               title: "Do you want to exit the application?".tr(),
//               confirmText: "yes".tr(),
//               cancelText: "no".tr(),
//               onConfirm: () => exit(0),
//             ).show();
//           },
//           child: Scaffold(
//             body: screens[cubit.currentIndex],
//             bottomNavigationBar: BottomNavigationBar(
//               currentIndex: cubit.currentIndex,
//               onTap: cubit.changeTab,
//               backgroundColor: whiteColor,
//               iconSize: 26,
//               selectedItemColor: orangeColor,
//               unselectedItemColor: blackColor,
//               unselectedLabelStyle: verySmallBlackColor.copyWith(fontSize: 12),
//               selectedLabelStyle: verySmallOrangeColor,
//               items: [
//                 BottomNavigationBarItem(
//                   icon: LocalImageIcon(
//                     localImageIconPath: "home-agreement (2).png",
//                     widthImage: 0.1,
//                     heightImage: 0.028,
//                     colorIcon:
//                         cubit.currentIndex == 0 ? orangeColor : blackColor,
//                   ),
//                   label: 'الرئيسية',
//                 ),
//                 BottomNavigationBarItem(
//                   icon: LocalImageIcon(
//                     localImageIconPath: "app.png",
//                     widthImage: 0.1,
//                     heightImage: 0.028,
//                     colorIcon:
//                         cubit.currentIndex == 1 ? orangeColor : blackColor,
//                   ),
//                   label: 'الاقسام',
//                 ),
//                 BottomNavigationBarItem(
//                   icon: LocalImageIcon(
//                     localImageIconPath: "setting-bulb.png",
//                     widthImage: 0.1,
//                     heightImage: 0.028,
//                     colorIcon:
//                         cubit.currentIndex == 2 ? orangeColor : blackColor,
//                   ),
//                   label: 'الاعدادات',
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
