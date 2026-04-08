import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:manager_app/Pages/home/home.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:manager_app/Pages/config.dart';

Future<bool> UsersLogin(
    String UserMobile, String Password, BuildContext context) async {
  String url = path_api +
      "users/login.php?user_mobile=" +
      UserMobile +
      "&user_pwd=" +
      Password +
      "&token=" +
      token;
  print("Login Url is : "+url);
  http.Response response = await http.get(url);
  if(json.decode(response.body)["code"] == "200")
  {
    Map arr = json.decode(response.body)["message"];
    SharedPreferences sh  = await SharedPreferences.getInstance();
    sh.setString(G_User_Id, arr["user_Id"]);
    sh.setString(G_User_Name, arr["user_Name"]);
    sh.setString(G_User_Mobile, arr["user_Mobile"]);
    sh.setString(G_User_Image, arr["user_Image"]);
    Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));
    print("Success");
    return true;
  }
  else{
    print("Failure");
    return false;
  }
}
