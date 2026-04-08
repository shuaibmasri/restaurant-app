import 'dart:convert';
import 'package:flutter/material.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:http/http.dart' as http;
import 'package:manager_app/Pages/config.dart';
import 'package:async/async.dart';
import 'package:path/path.dart';

// ignore: non_constant_identifier_names
Future<bool> SaveData(Map arrInsert, String pageUrl, BuildContext context,
    Widget Function()? movePage, String type) async {
  String url = path_api + pageUrl + "?token=" + token;
print(url);
print(arrInsert);
  http.Response response = await http.post(url, body: arrInsert);
  if (json.decode(response.body)["code"] == "200") {
    if (type == "Insert") {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => movePage!()));
    } else {
      Navigator.pop(context);
    }
    print("Success");
    return true;
  } else {
    print("Failer");
    return false;
  }
}

// ignore: non_constant_identifier_names
Future<bool> UploadFileWithData(
    dynamic imageFile,
    Map arrInsert,
    String pageUrl,
    BuildContext context,
    Widget Function() movePage,

    String type) async {
  print("Save Url is : "+path_api + pageUrl + "?token=" + token);
  if(imageFile == null)
    {
      await SaveData(arrInsert, pageUrl, context, movePage, type);
      return false;
    }
  String url = path_api + pageUrl + "?token=" + token;
  // ignore: deprecated_member_use
  var stream = http.ByteStream(DelegatingStream.typed(imageFile.openRead()));
  var length = await imageFile.length();
  var uri = Uri.parse(url);
  print("Save Url is : "+uri.toString());
  var requast = new http.MultipartRequest("POST", uri);
  var multiPartFile = new http.MultipartFile("file", stream, length,
      filename: basename(imageFile.path));
  for (var entry in arrInsert.entries) {
    requast.fields[entry.key] = entry.value;
  }
  requast.files.add(multiPartFile);
  var response = await requast.send();
  if (response.statusCode == 200) {
    Navigator.pop(context);
    print("Send Successes");
    return true;
  } else {
    print("Send Failur");
    return false;
  }
}

// Future<bool> UpdateData(
//     Map arrUpdate, String pageUrl, BuildContext context) async {
//   String url = path_api + pageUrl + "?token=" + token;
//   http.Response response = await http.post(url, body: arrUpdate);
//   if (json.decode(response.body)["code"] == "200") {
//     Navigator.pop(context);
//     print("Success");
//     return true;
//   } else {
//     print("Failer");
//     return false;
//   }
// }

Future<List?> getData(
    int count, String pageUrl, String strSearch, String parms) async {
  String url = path_api +
      pageUrl +
      "?${parms}txtsearch=$strSearch&start=$count&end=10&token=" +
      token;
  print("My Url Is $url");
  http.Response response = await http.get(url);
  if (json.decode(response.body)["code"] == "200") {
    List arr = json.decode(response.body)["message"];
    print("Success");
    return arr;
  } else {
    print("Failure");
    return null;
  }
}

Future<List?> getDataDropDown(
    String pageUrl, String parms) async {
  String url = path_api + pageUrl + "?${parms}token=" + token;
  http.Response response = await http.get(url);
  if (json.decode(response.body)["code"] == "200") {
    List arr = json.decode(response.body)["message"];
    print("Success");
    return arr;
  } else {
    print("Failure");
    return null;
  }
}

Future<bool> deleteData(String colId, String valId, String pageUrl) async {
  String url = path_api + pageUrl + "?$colId=$valId&token=" + token;
  http.Response response = await http.get(url);
  print(url);
  if (json.decode(response.body)["code"] == "200") {
    return true;
  } else {
    return false;
  }
}
