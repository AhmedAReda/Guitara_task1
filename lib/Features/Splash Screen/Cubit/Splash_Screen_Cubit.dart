import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../Core/My_Services/My_Services.dart';
import '../../../Core/App_Route/App_Route.dart';

class SplashScreenCubit extends Cubit<String> {
  final MyServices myServices;

  SplashScreenCubit({required this.myServices}) : super('');

  Future<void> decideNextRoute() async {
    await Future.delayed(const Duration(seconds: 3));

    emit(AppRoute.startStream);
  }
}
