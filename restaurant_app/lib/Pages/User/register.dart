import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/Pages/Tips/generalFunctions.dart';
import 'package:restaurant_app/Pages/User/login.dart';
import 'package:restaurant_app/Pages/component/progress.dart';
import 'package:restaurant_app/Pages/home/home.dart';
import 'package:restaurant_app/Pages/provider/loading.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toast/toast.dart';

import '../config.dart';

class Register extends StatefulWidget {
  @override
  _RegisterState createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  bool isLoading = false;
  var _formKey = GlobalKey<FormState>();
  TextEditingController txtCusName = new TextEditingController();
  TextEditingController txtCusMobile = new TextEditingController();
  TextEditingController txtCusPwd = new TextEditingController();
  TextEditingController txtCusEmail = new TextEditingController();
  void SaveDataCustomer(context, LoadingController load) async {
    if (!await checkInternetConn()) {
      Toast.show("There is not Internt Connection", context,
          duration: Toast.LENGTH_SHORT, gravity: Toast.BOTTOM);
    }
    bool chickValid = _formKey.currentState.validate();
    load.add_loading();
    if (chickValid) {
      isLoading = true;
      load.add_loading();
      Map arr = {
        "cus_name": txtCusName.text,
        "cus_mobile": txtCusMobile.text,
        "cus_pwd": txtCusPwd.text,
        "cus_email": txtCusEmail.text,
      };
      Map arrResult = await SaveDataList(
          arr, "customer/insert_customer.php", context, "Insert");
      isLoading = arrResult != null ? true:false;
      if(isLoading){
        SharedPreferences sh  = await SharedPreferences.getInstance();
        sh.setString(G_Cus_Id, arrResult["cus_id"]);
        sh.setString(G_Cus_Name, arrResult["cus_name"]);
        sh.setString(G_Cus_Mobile, arrResult["cus_mobile"]);
        sh.setString(G_Cus_Email, arrResult["cus_email"]);
        sh.setString(G_Cus_Image, arrResult["cus_image"]);
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Home()));
      }
      load.add_loading();
    } else {
      Toast.show("Please, Fill Data", context,
          duration: Toast.LENGTH_SHORT, gravity: Toast.BOTTOM);
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    txtCusName.dispose();
    txtCusMobile.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<LoadingController>(context);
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
                    key: _formKey,
                    child: ListView(
                      children: <Widget>[
                        Container(
                          margin: EdgeInsets.all(15.0),
                          padding: EdgeInsets.only(right: 20.0, left: 20.0),
                          child: Text(
                            "إنشاء حساب جديد",
                            style: TextStyle(fontSize: 25.0, color: Colors.red),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom: 20.0),
                          padding: EdgeInsets.only(right: 20.0, left: 20.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                          child: TextFormField(
                            controller: txtCusName,
                            decoration: InputDecoration(
                              hintText: "الإسم الكامل",
                              border: InputBorder.none,
                            ),
                            validator: (String value) {
                              if (value.isEmpty || value.length < 1) {
                                return 'يجب إدخال الإسم الكامل';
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
                          child: TextFormField(
                            controller: txtCusEmail,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              hintText: "البريد الإلكتروني",
                              border: InputBorder.none,
                            ),
                            validator: (String value) {
                              if (value.indexOf('.') == -1 ||
                                  value.indexOf('@') == -1) {
                                return 'يجب إدخال "البريد الإلكتروني';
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
                          child: TextFormField(
                            controller: txtCusPwd,
                            obscureText: true,
                            decoration: InputDecoration(
                              hintText: "كلمة المرور",
                              border: InputBorder.none,
                            ),
                            validator: (String value) {
                              if (value.isEmpty || value.length < 6) {
                                return 'يجب إدخال كلمة المرور';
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
                          child: TextFormField(
                            controller: txtCusMobile,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: "رقم الهاتف",
                              border: InputBorder.none,
                            ),
                            validator: (String value) {
                              if (value.isEmpty || value.length < 7) {
                                return 'يجب إدخال رقم الهاتف';
                              }
                            },
                          ),
                        ),
                        isLoading
                            ? circularProgress()
                        :MaterialButton(
                                onPressed: () {
                                  SaveDataCustomer(context, myProvider);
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
                                    'تسجيل',
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 20.0),
                                  ),
                                ),
                              )
                            ,
                        Container(
                          margin: EdgeInsets.only(top: 10.0),
                          alignment: Alignment.bottomCenter,
                          child: Text(
                              'عند النقر على زر دخول فإنك توافق على شروط سياسات وقوانين التطبيق'),
                        ),
                      ],
                    )),
              ),
              Container(
                margin: EdgeInsets.only(top: 20.0),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      'لديك حساب بالفعل؟',
                      style: TextStyle(color: Colors.black, fontSize: 16.0),
                    ),
                    Padding(padding: EdgeInsets.all(10.0)),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => Login()));
                      },
                      child: Text(
                        'دخول',
                        style: TextStyle(color: Colors.red, fontSize: 16.0),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
