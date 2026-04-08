import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:restaurant_app/Pages/User/login.dart';

class MyProfile extends StatefulWidget {
  @override
  _MyProfileState createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> {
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
                          padding: EdgeInsets.only(right: 20.0, left: 20.0),
                          child: Text(
                            "تغيير الإعدادات الشخصية",
                            style: TextStyle(fontSize: 25.0, color: Colors.red),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom:20.0),
                          padding: EdgeInsets.only(right: 20.0, left: 20.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                          child: TextFormField(
                            decoration: InputDecoration(
                              hintText: "الإسم الكامل",
                              border: InputBorder.none,
                            ),
                            validator: (String value){
                              if(value.isEmpty || value.length < 1){
                                return 'يجب إدخال الإسم الكامل';
                              }
                            },
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom:10.0),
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
                        Container(
                          margin: EdgeInsets.only(bottom:10.0),
                          padding: EdgeInsets.only(right: 20.0, left: 20.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                          child: TextFormField(
                            obscureText: true,
                            decoration: InputDecoration(
                              hintText: "كلمة المرور",
                              border: InputBorder.none,
                            ),
                            validator: (String value){
                              if(value.isEmpty || value.length < 6){
                                return 'يجب إدخال كلمة المرور';
                              }
                            },
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom:10.0),
                          padding: EdgeInsets.only(right: 20.0, left: 20.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: "رقم الهاتف",
                              border: InputBorder.none,
                            ),
                            validator: (String value){
                              if(value.isEmpty || value.length < 7){
                                return 'يجب إدخال رقم الهاتف';
                              }
                            },
                          ),
                        ),
                        MaterialButton(
                          onPressed: (){},
                          child: Container(
                            alignment: Alignment.center,
                            width: MediaQuery.of(context).size.width,
                            margin: EdgeInsets.only(bottom:10.0,top: 30.0),
                            padding: EdgeInsets.all(2.0),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(25.0),
                            ),
                            child: Text('حفظ',style: TextStyle(color: Colors.white,fontSize: 20.0),),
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
