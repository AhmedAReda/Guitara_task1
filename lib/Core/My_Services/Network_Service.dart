import 'package:easy_localization/easy_localization.dart';
import 'package:http/http.dart' as http;
import '../Constant/Flushbar/Flushbar_Service.dart';
import '../Constant/Colors/Colors.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NetworkService {
  static bool _shownInternetRestored = false;

  static Future<void> checkInternetAndHandle<T extends BlocBase>(
    T bloc, {
    bool showRestoreMessage = true,
    required Future<void> Function() onConnected,
    required void Function() onDisconnected,
  }) async {
    try {
      final response = await http.get(Uri.parse('https://www.google.com'));

      if (response.statusCode == 200) {
        if (showRestoreMessage && !_shownInternetRestored) {
          FlushbarService().showSnackbar(
            message: "Internet_connection_restored".tr(),
            backgroundColor: blueColor,
          );
          _shownInternetRestored = true;
        }
        await onConnected();
      } else {
        _handleOffline();
        onDisconnected();
      }
    } catch (_) {
      _handleOffline();
      onDisconnected();
    }
  }

  static void _handleOffline() {
    FlushbarService().showSnackbar(
      message: "No_Internet".tr(),
    );
    _shownInternetRestored = false;
  }
}
