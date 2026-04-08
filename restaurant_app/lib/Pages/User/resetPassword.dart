
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:restaurant_app/Pages/User/register.dart';

class ResetPassword extends StatefulWidget {
  @override
  _ResetPasswordState createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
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
                      margin: EdgeInsets.all(15.0),
                      padding: EdgeInsets.only(right: 30.0, left: 20.0),
                      child: Text(
                        "إعادة تعيين كلمة المرور",
                        style: TextStyle(fontSize: 25.0, color: Colors.red),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.all(10.0),
                      padding: EdgeInsets.only(right: 20.0, left: 20.0),
                      child: Text(
                        "قم بإدخال بريدك الإلكتروني ثم انقر على زر إرسال ليتم ارسال كود إعادة تعيين كلمة المرور",
                        style: TextStyle(fontSize: 16.0, color: Colors.grey),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom:15.0,top: 30.0),
                      padding: EdgeInsets.only(right: 20.0, left: 20.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: "البريد الإلكتروني",
                          border: InputBorder.none,
                        ),
                        validator: (String value){
                          if(value.isEmpty || value.length < 1
                          || value.indexOf('.')== -1 || value.indexOf('@') == -1){
                            return 'يجب إدخال "البريد الإلكتروني';
                          }
                        },
                      ),
                    ),
                    MaterialButton(
                        onPressed: (){},
                    child: Container(
                      alignment: Alignment.center,
                      width: MediaQuery.of(context).size.width,
                      margin: EdgeInsets.only(bottom:10.0,top: 20.0),
                      padding: EdgeInsets.all(2.0),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      child: Text('إرسال',style: TextStyle(color: Colors.white,fontSize: 20.0),),
                    ),),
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
