import 'package:flutter/material.dart';
import 'dart:io';

import 'package:shared_preferences/shared_preferences.dart';

const Color primaryColor = Color(0xffFF0000);
final String token = "wjeiwenwejwkejwke98w9e8wewnew8wehwenj232jh32j3h2j3h2j";

SharedPreferences prefs;
final String path_api = "http://10.48.0.18:80/RestaurantApi/api/";
final String path_images = "http://10.48.0.18:80/RestaurantApi/images/";
final String images_category = path_images + "category/";
final String imagesFood = path_images + "food/";
final String currency = "ر.ي";

String G_Cus_Id_val = "";

final String G_Cus_Id = "cus_Id";
final String G_Cus_Name = "cus_Name";
final String G_Cus_Mobile = "cus_Mobile";
final String G_Cus_Image = "cus_Image";
final String G_Cus_Email = "cus_Email";

Future<bool> checkInternetConn() async {
  try {
    final result = await InternetAddress.lookup("google.com");
    if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
      print("Connection");
      return true;
    }
    else {
      print("Not Connection");
      return false;
    }
  } on SocketException catch (_) {
    print("Not Connection");
    return false;
  }
}
