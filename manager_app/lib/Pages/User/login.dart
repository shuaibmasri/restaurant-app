import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:manager_app/Pages/User/login_data.dart';
import 'package:manager_app/Pages/component/progress.dart';
import 'package:manager_app/Pages/config.dart';
import 'package:manager_app/Pages/provider/loading.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:toast/toast.dart';

class Login extends StatefulWidget {
  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool isLoading = false;
  TextEditingController txtMobile = new TextEditingController();
  TextEditingController txtPwd = new TextEditingController();
 void login(context,load) async {
    if (!await checkInternetConn()) {
      Toast.show("There is not Internt Connection", context,
          duration: Toast.LENGTH_SHORT, gravity: Toast.BOTTOM);
    }
    if (txtMobile.text.isNotEmpty && txtPwd.text.isNotEmpty) {
     isLoading = true;
     load.add_loading();
      bool resulst = await UsersLogin(txtMobile.text, txtPwd.text, context);
      isLoading = resulst;
      load.add_loading();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          actions: <Widget>[
            IconButton(
                icon: const Icon(Icons.arrow_forward_ios),
                color: Colors.black,
                tooltip: 'رجوع',
                onPressed: () => Navigator.of(context).pop()),
          ]),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          margin: EdgeInsets.all(10.0),
          child: Column(
            children: <Widget>[
              Expanded(
                child: Form(
                    child: ListView(
                  children: <Widget>[
                    Container(
                      margin: EdgeInsets.all(30.0),
                      padding: EdgeInsets.only(right: 20.0, left: 20.0),
                      child: Text(
                        "تسجل الدخول",
                        style: TextStyle(fontSize: 25.0, color: Colors.red),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom: 30.0),
                      padding: EdgeInsets.only(right: 20.0, left: 20.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      child: TextFormField(
                        autofocus: true,
                        keyboardType: TextInputType.phone,
                        maxLines: 1,
                        controller: txtMobile,
                        decoration: InputDecoration(
                          hintText: "رقم الموبايل",
                          border: InputBorder.none,
                          suffixIcon: IconButton(
                            onPressed: txtMobile.clear,
                            icon: Icon(Icons.clear),
                          ),
                        ),
                        validator: (String? value) {
                          if (value!.isEmpty ||
                              value.length < 1 ||
                              value.indexOf('.') == -1 ||
                              value.indexOf('@') == -1) {
                            return 'يجب إدخال رقم الموبايل';
                          }
                        },
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom: 10.0),
                      padding: EdgeInsets.only(right: 20.0, left: 20.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: txtPwd,
                              obscureText: true,
                              decoration: InputDecoration(
                                hintText: "كلمة المرور",
                                border: InputBorder.none,
                                suffixIcon: IconButton(
                                  onPressed: txtPwd.clear,
                                  icon: Icon(Icons.clear),
                                ),
                              ),
                              validator: (String? value) {
                                if (value!.isEmpty || value.length < 6) {
                                  return 'يجب إدخال كلمة المرور';
                                }
                              },
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              //Navigator.push(context, MaterialPageRoute(builder: (context)=>ResetPassword()));
                            },
                            child: Text(
                              'نسيت؟',
                              style: TextStyle(color: Colors.red),
                            ),
                          )
                        ],
                      ),
                    ),
                    Consumer<LoadingController>(
                        builder: (context, load, child) {
                      return isLoading
                          ? circularProgress()
                          : MaterialButton(
                              onPressed: () {
                                //Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Home()));
                                //print('Login');
                                login(context,load);
                              },
                              child: Container(
                                alignment: Alignment.center,
                                width: MediaQuery.of(context).size.width,
                                margin:
                                    EdgeInsets.only(bottom: 10.0, top: 30.0),
                                padding: EdgeInsets.all(2.0),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(25.0),
                                ),
                                child: Text(
                                  'دخول',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 20.0),
                                ),
                              ),
                            );
                    })
                  ],
                )),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
