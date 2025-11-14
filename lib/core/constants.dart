import 'package:flutter/material.dart';

class Constants {
  Constants._();

  static const String authUserKey = 'auth.user';

  static const String kCurrentAppVersion = "3.0";

  static const int primaryColor = 0xFF556359;
  static const int secondaryColor = 0xFFF4F3F7;
  static const int errorColor = 0xFFB00020;

  static const Color kPrimaryColor = Color(primaryColor);
  static const Color kSecondaryColor = Color(secondaryColor);
  static const Color kErrorColor = Color(errorColor);

  static const String AVATAR_URL =
      'https://parsefiles.back4app.com/UR3Vby5HJoQqX9Mo7YuWyDoBFzKsXgOgqFOgb06L/f6b5ae2008431aa160683a9b0d2f7e44_profile.jpg';
}

class HiveName {
  static const String notificationBox = 'notificationBox';
  static const String notificationKey = 'notificationData';
  static const String deviceToken = 'deviceToken';
  static const String pickedBox = 'picked_box';
  static const String packagingBox = 'packaging_box';
  static const String returnTaskBox = 'return_task_box';
  static const String inventoryBox = 'inventory_box';
  static const String productBox = 'product_box';
  static const String inventoryCountBox = 'inventory_count_box';
}
