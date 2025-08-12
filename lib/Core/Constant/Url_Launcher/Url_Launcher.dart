import 'package:url_launcher/url_launcher.dart';
import '../Flushbar/Flushbar_Service.dart';

class UrlLauncherService {
  final FlushbarService _flushbarService;

  UrlLauncherService({FlushbarService? flushbarService})
      : _flushbarService = flushbarService ?? FlushbarService();

  Future<void> launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } else {
      _flushbarService.showSnackbar(
        message: "تعذر فتح الرابط : $url",
      );
    }
  }

  Future<void> openWhatsApp(String phone) async {
    final Uri uri = Uri.parse("https://wa.me/$phone");
    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } else {
      _flushbarService.showSnackbar(
        message: "تعذر فتح واتساب",
      );
    }
  }

  Future<void> openGoogleMaps(double lat, double lng) async {
    final Uri uri =
        Uri.parse("https://www.google.com/maps/search/?api=1&query=$lat,$lng");
    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } else {
      _flushbarService.showSnackbar(
        message: "تعذر فتح خرائط جوجل",
      );
    }
  }
}
