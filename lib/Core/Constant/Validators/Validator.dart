import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

validatorInput(
    String val,
    // int min,
    // int max,
    String type,
    {String? password,
    required BuildContext context}) {
  final RegExp startsWithLetterRegExp = RegExp(r'^[a-zA-Z]');
  final RegExp startsWithLettersRegExp = RegExp(r'^[A-Za-z\u0600-\u06FF]');
  final RegExp noSpacesRegExp = RegExp(r'^\S+$');
  final RegExp validCharactersRegExp = RegExp(r'^[a-zA-Z0-9_-]+$');
  final RegExp emailRegExp = RegExp(r'^[a-zA-Z].*$');
  final int minLengthName = 3;
  final int maxLengthName = 255;
  final int maxLengthEmail = 255;
  final int minLengthPhone = 11;
  final int minLengthPassword = 6;
  final int minLengthConfirmPassword = 6;

  if (type == "username") {
    // if (!GetUtils.isUsername(val)) {
    //   return "Not Valid Username";
    // }
    if (val.isEmpty) {
      return 'Name_empty'.tr();
    }
    if (val.length < minLengthName) {
      return 'Name_minLength'.tr();
    }
    if (val.length < minLengthName) {
      return 'Name_maxLength'.tr();
    }
    // if (!noSpacesRegExp.hasMatch(val)) {
    //   return '${getLang(context, "Name_condition1")}';
    // }
    if (!startsWithLettersRegExp.hasMatch(val)) {
      return 'Name_condition2'.tr();
    }
    // if (!validCharactersRegExp.hasMatch(val)) {
    //   return '${getLang(context, "Name_condition3")}';
    // }
    if (RegExp(r'^[0-9٠-٩]').hasMatch(val)) {
      return 'Name_condition4'.tr();
    } else
      return null;
  }

  if (type == "email") {
    // if (!GetUtils.isEmail(val)) {
    //   return "Not Valid Email";
    // }
    if (val.isEmpty) {
      return 'Email_empty'.tr();
    }
    if (!emailRegExp.hasMatch(val)) {
      return 'Email_condition1'.tr();
    }
    if (val.startsWith('@')) {
      return 'Email_condition2'.tr();
    }
    if (!val.contains('@gmail.com')) {
      return 'Email_condition3'.tr();
    }
    if (val.length > maxLengthEmail)
      return 'Email_maxLength'.tr();
    else
      return null;
  }

  if (type == "phone") {
    // if (!GetUtils.isPhoneNumber(val)) {
    //   return "Not Valid Phone";
    // }
    if (val.isEmpty) {
      return 'Phone_empty'.tr();
    }
    if (val.length < minLengthPhone) {
      return 'Phone_length'.tr();
    } else
      return null;
  }

  if (type == "the_value") {
    if (val.isEmpty) {
      return 'val_empty'.tr();
    }
  }

  if (type == "car_account") {
    if (val.isEmpty) {
      return 'car_account_required'.tr();
    }
  }

  if (type == "commit") {
    if (val.isEmpty) {
      return 'comment_required'.tr();
    }
  }

  if (type == "message") {
    if (val.isEmpty) {
      return 'message_required'.tr();
    }
  }

  if (type == "Driver_number") {
    if (val.isEmpty) {
      return 'Driver_number_is_required'.tr();
    }
  }

  if (type == "trip_number") {
    if (val.isEmpty) {
      return 'trip_number_is_required'.tr();
    }
  }

  if (type == "address") {
    if (val.isEmpty) {
      return 'Address_empty'.tr();
    }
  }

  if (type == 'Tax Number (Business License)') {
    if (val.isEmpty) {
      return 'Tax Number (Business License) is required'.tr();
    }
  }

  if (type == 'Enter the Business Name') {
    if (val.isEmpty) {
      return 'Business Name is required'.tr();
    }
  }

  if (type == 'Business Details') {
    if (val.isEmpty) {
      return 'Business Details is required'.tr();
    }
  }

  if (type == 'Your opinion matters to us') {
    if (val.isEmpty) {
      return 'our opinion is required'.tr();
    }
  }

  if (type == 'Enter the Business Address') {
    if (val.isEmpty) {
      return 'Business Address is required'.tr();
    }
  }

  if (type == "question") {
    if (val.isEmpty) {
      return 'Question_empty'.tr();
    }
  }

  if (type == "date") {
    if (val.isEmpty) {
      return 'date_empty'.tr();
    }
  }

  if (type == "Transfer details") {
    if (val.isEmpty) {
      return 'Transfer details is required'.tr();
    }
  }

  if (type == "problem") {
    if (val.isEmpty) {
      return 'problem_required'.tr();
    }
  }

  if (type == 'Penal_clause') {
    if (val.isEmpty) {
      return 'Penal_clause_empty'.tr();
    }
  }

  if (type == 'price') {
    if (val.isEmpty) {
      return 'price_empty'.tr();
    }
  }

  if (type == 'event') {
    if (val.isEmpty) {
      return 'Event'.tr();
    }
  }

  if (type == 'Alert_Name') {
    if (val.isEmpty) {
      return 'Alert_Name_is_required'.tr();
    }
  }

  if (type == 'Alert_Information') {
    if (val.isEmpty) {
      return 'Alert_Information_is_required'.tr();
    }
  }

  if (type == 'send') {
    if (val.isEmpty) {
      return 'Send'.tr();
    }
  }

  if (type == 'details') {
    if (val.isEmpty) {
      return 'Details'.tr();
    }
  }

  if (type == 'nationalNumber') {
    if (val.isEmpty) {
      return 'nationalNumber_required'.tr();
    }
  }

  if (type == 'frontPartOfTheIDCard') {
    if (val.isEmpty) {
      return 'frontPartOfTheIDCard_required'.tr();
    }
  }

  if (type == 'backPartOfTheIDCard') {
    if (val.isEmpty) {
      return 'backPartOfTheIDCard_required'.tr();
    }
  }

  if (type == 'Account Number') {
    if (val.isEmpty) {
      return 'Account_Number_Empty'.tr();
    }
    // if (!RegExp(r'^[0-9٠-٩]+$').hasMatch(val)) {
    //   return '${getLang(context, "Enter_numbers_only")}';
    // }
  }

  if (type == 'Customer Account Number') {
    if (val.isEmpty) {
      return 'Customer Account Number is required'.tr();
    }
  }

  if (type == 'Deposit amount') {
    if (val.isEmpty) {
      return 'Deposit amount'.tr();
    }
    if (!RegExp(r'^[0-9٠-٩]+$').hasMatch(val)) {
      return 'Enter_numbers_only'.tr();
    }
  }

  if (type == 'Withdrawal amount') {
    if (val.isEmpty) {
      return 'Withdrawal Amount is required'.tr();
    }
    if (!RegExp(r'^[0-9٠-٩]+$').hasMatch(val)) {
      return 'Enter_numbers_only'.tr();
    }
  }

  if (type == 'Transferred Number') {
    if (val.isEmpty) {
      return 'Transferred Number required'.tr();
    }
    if (!RegExp(r'^[0-9٠-٩]+$').hasMatch(val)) {
      return 'Enter_numbers_only'.tr();
    }
  }

  if (type == 'code') {
    if (val.isEmpty) {
      return 'enter_code'.tr();
    }
  }

  if (type == 'Conversion Value') {
    if (val.isEmpty) {
      return 'The_conversion_value_empty'.tr();
    }
    if (!RegExp(r'^[0-9٠-٩]+$').hasMatch(val)) {
      return 'Enter_numbers_only'.tr();
    }
  }

  if (type == "answer question") {
    if (val.isEmpty) {
      return 'Answer_empty'.tr();
    }
  }

  if (type == 'driving license') {
    if (val.isEmpty) {
      return 'The front part of the driving license is required'.tr();
    }
  }

  if (type == 'Vehicle type') {
    if (val.isEmpty) {
      return 'Vehicle type is required'.tr();
    }
  }

  if (type == 'Type of business') {
    if (val.isEmpty) {
      return 'Type of business is required'.tr();
    }
  }

  if (type == 'Maximum_amount_borrow') {
    if (val.isEmpty) {
      return 'Maximum_amount_borrow_is_required'.tr();
    }
  }

  if (type == 'start') {
    if (val.isEmpty) {
      return 'Starting_place_is_required'.tr();
    }
  }
  if (type == 'end') {
    if (val.isEmpty) {
      return 'Ending_place_is_required'.tr();
    }
  }
  if (type == 'station') {
    if (val.isEmpty) {
      return 'Maining_place_is_required'.tr();
    }
  }
  if (type == 'passengers') {
    if (val.isEmpty) {
      return 'Numbering_of_passengers'.tr();
    }
  }
  if (type == 'time') {
    if (val.isEmpty) {
      return 'time_is_required'.tr();
    }
  }
  if (type == 'station_stop') {
    if (val.isEmpty) {
      return 'station_is_required'.tr();
    }
  }

  if (type == 'Delivery_from_field_is_required') {
    if (val.isEmpty) {
      return 'Delivery_from_field_is_required'.tr();
    }
  }

  if (type == 'Delivery_to_field_is_required') {
    if (val.isEmpty) {
      return 'Delivery_to_field_is_required'.tr();
    }
  }

  if (type == 'Details_field_is_required') {
    if (val.isEmpty) {
      return 'Details_field_is_required'.tr();
    }
  }

  if (type == 'Driver_number_is_required') {
    if (val.isEmpty) {
      return 'Driver_number_is_required'.tr();
    }
  }

  if (type == 'price_empty') {
    if (val.isEmpty) {
      return 'price_empty'.tr();
    }
  }

  if (type == "password") {
    if (val.isEmpty) {
      return 'Password_empty'.tr();
    }
    // if (!RegExp(r'^[a-zA-Z0-9]+$').hasMatch(val)) {
    //   return '${getLang(context, "Password_condition")}';
    // }

    // final passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d]{8,30}$');
    // return passwordRegex.hasMatch(val)?null:'${getLang(context, "Password_length")}';
    if (val.length < minLengthPassword) {
      return 'Password_length'.tr();
    } else
      return null;
  }
  if (type == "Createpassword") {
    if (val.isEmpty) {
      return 'Password_empty'.tr();
    }

    // if (!RegExp(r'^[a-zA-Z0-9]+$').hasMatch(val)) {
    //   return '${getLang(context, "Password_condition")}';
    // }

    // final passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d]{8,30}$');
    // return passwordRegex.hasMatch(val)?null:'${getLang(context, "Password_not_correct")}';

    // if (val.length < minLengthPassword)
    //   return '${getLang(context, "Password_length")}';
    // else
    //   return null;
  }

  if (type == "confirm password") {
    if (val.isEmpty) {
      return 'ConfirmPassword_empty'.tr();
    }
    if (val.length < minLengthConfirmPassword)
      return 'ConfirmPassword_length'.tr();
    if (val != password) {
      return 'ConfirmPassword_condition'.tr();
    }
    return null;
  }
}
