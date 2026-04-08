
import 'dart:io';
import 'package:flutter/material.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:shared_preferences/shared_preferences.dart';

const Color primaryColor = Color(0xffFF0000);
final String token = "wjeiwenwejwkejwke98w9e8wewnew8wehwenj232jh32j3h2j3h2j";

late SharedPreferences prefs;
// ignore: non_constant_identifier_names
final String path_api = "http://10.48.0.16:80/RestaurantApi/api/";
// ignore: non_constant_identifier_names
final String path_images = "http://10.48.0.16:80/RestaurantApi/images/";

 // ignore: non_constant_identifier_names
 String G_User_Id_val = "";

// ignore: non_constant_identifier_names
final String G_User_Id = "user_Id";
// ignore: non_constant_identifier_names
final String G_User_Name = "user_Name";
// ignore: non_constant_identifier_names
final String G_User_Mobile = "user_Mobile";
// ignore: non_constant_identifier_names
final String G_User_Image = "user_Image";

Future<bool> checkInternetConn() async {
 try{
  final result  = await InternetAddress.lookup("google.com");
  if(result.isNotEmpty && result[0].rawAddress.isNotEmpty){
   print("Connection");
   return true;
  }
  else{
   print("Not Connection");
   return false;
  }
 } on SocketException catch (_){
  print("Not Connection");
  return false;
 }
}