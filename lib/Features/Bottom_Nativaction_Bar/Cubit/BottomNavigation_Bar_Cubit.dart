import 'package:flutter_bloc/flutter_bloc.dart';
import 'BottomNavigation_Bar_State.dart';

class BottomNavigationBarCubit extends Cubit<BottomNavigationBarState> {
  BottomNavigationBarCubit() : super(BottomNavigationBarInitial());

  int currentIndex = 0;

  void changeTab(int index) {
    currentIndex = index;
    emit(BottomNavigationBarTabChanged());
  }
}
