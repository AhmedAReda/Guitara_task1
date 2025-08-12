import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import '../../Status_Request/Status_Request.dart';
import '../Check_Internet/Check_Internet.dart';

class Crud {
  Future<Either<StatusRequest, dynamic>> postData(
    String linkUrl,
    dynamic data, {
    Map<String, String>? headers,
    bool isJson = false,
  }) async {
    try {
      print("🌐 الاتصال على الرابط (POST): $linkUrl");

      if (await checkInternet()) {
        http.Response response;

        if (isJson) {
          response = await http.post(
            Uri.parse(linkUrl),
            body: jsonEncode(data),
            headers: {
              ...?headers,
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          );
        } else {
          response = await http.post(
            Uri.parse(linkUrl),
            body: data,
            headers: headers,
          );
        }

        print("🚀 Post Status Code is : ${response.statusCode}");

        if ([200, 201, 400, 401, 405, 422, 409].contains(response.statusCode)) {
          final responseBody = jsonDecode(response.body);
          return Right(responseBody);
        } else {
          return const Left(StatusRequest.serverFailure);
        }
      } else {
        print("📡 الإنترنت غير متصل (قبل الإرسال)");
        return const Left(StatusRequest.offline);
      }
    } on SocketException catch (e) {
      print("📡 لا يوجد اتصال بالإنترنت (SocketException): $e");
      return const Left(StatusRequest.offline);
    } catch (e) {
      print("❌ Exception in POST Request: $e");
      return const Left(StatusRequest.serverFailure);
    }
  }

  Future<Either<StatusRequest, dynamic>> getData(
    String linkUrl, {
    Map<String, String>? headers,
  }) async {
    try {
      print("🌐 الاتصال على الرابط (GET): $linkUrl");

      if (await checkInternet()) {
        final response = await http.get(Uri.parse(linkUrl), headers: headers);

        print("🚀 Get Status Code is : ${response.statusCode}");

        if ([200, 201, 400, 401, 405, 422, 409].contains(response.statusCode)) {
          final responseBody = jsonDecode(response.body);
          return Right(responseBody);
        } else {
          return const Left(StatusRequest.serverFailure);
        }
      } else {
        print("📡 الإنترنت غير متصل (قبل الإرسال)");
        return const Left(StatusRequest.offline);
      }
    } on SocketException catch (e) {
      print("📡 لا يوجد اتصال بالإنترنت (SocketException): $e");
      return const Left(StatusRequest.offline);
    } catch (e) {
      print("❌ Exception in GET Request: $e");
      return const Left(StatusRequest.serverFailure);
    }
  }
}
