
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:restaurant_app/Pages/Bill/bill.dart';
import 'package:restaurant_app/Pages/Product/category.dart';
import 'package:restaurant_app/Pages/Shopping/shopping.dart';
import 'package:restaurant_app/Pages/User/changePassword.dart';
import 'package:restaurant_app/Pages/User/login.dart';
import 'package:restaurant_app/Pages/User/myProfile.dart';
import 'package:restaurant_app/Pages/favorite/favorite.dart';
import 'package:restaurant_app/Pages/order/tracking.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config.dart';

class Account extends StatefulWidget {
  @override
  _AccountState createState() => _AccountState();
}

class _AccountState extends State<Account> {
  Logout(context) async {
    SharedPreferences sh  = await SharedPreferences.getInstance();
    sh.remove(G_Cus_Id);
    sh.remove(G_Cus_Name);
    sh.remove(G_Cus_Mobile);
    sh.remove(G_Cus_Email);
    sh.remove(G_Cus_Image);
    sh.clear();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Login()));
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).copyWith(dividerColor: Colors.transparent);
    return Container(
      child: Drawer(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: ListView(
            children: <Widget>[
              UserAccountsDrawerHeader(
                accountName: Text(
                  "Shuaib",
                  style: TextStyle(fontSize: 20.0, color: Colors.black),
                ),
                accountEmail: Text(
                  "Shuaib@gmail.com",
                  style: TextStyle(color: Colors.grey),
                ),
                currentAccountPicture: GestureDetector(
                  child: new CircleAvatar(
                    backgroundColor: Colors.red,
                    child: Icon(
                      Icons.person,
                      color: Colors.white,
                    ),
                  ),
                ),
                decoration: BoxDecoration(color: Colors.grey[100]),
              ),
              Container(
                padding: EdgeInsets.only(right: 10.0, left: 10.0),
                child: Column(
                  children: <Widget>[
                    InkWell(
                      onTap: () {},
                      child: ListTile(
                        title: Text(
                          "الصفحة الرئيسية",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20.0,
                          ),
                        ),
                        leading: Icon(
                          Icons.home,
                          color: Colors.red,
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.grey,
                          size: 16.0,
                        ),
                      ),
                    ),
                    Divider(
                      color: Colors.grey[500],
                    ),
                  ],
                ),
              ),
              Theme(
                data: theme,
                child: ExpansionTile(
                    title: Text("إعداد الحساب"),
                  children: <Widget>[
                    //*****************Start Child Account
                    Container(
                      padding: EdgeInsets.only(right: 10.0, left: 10.0),
                      child:  Column(
                        children: <Widget>[
                          InkWell(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => new MyProfile()));
                            },
                            child:ListTile(
                              title: Text(
                                "الإعدادات الشخصية",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20.0,
                                ),
                              ),
                              leading: Icon(
                                Icons.person,
                                color: Colors.red,
                              ),
                              trailing: Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.grey,
                                size: 16.0,
                              ),
                            ),
                          ),
                          Divider(
                            color: Colors.grey[500],
                          )
                        ],

                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(right: 10.0, left: 10.0),
                      child:  Column(
                        children: <Widget>[
                          InkWell(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => new ChangePassword()));
                            },
                            child:ListTile(
                              title: Text(
                                "تغيير كلمة المرور",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20.0,
                                ),
                              ),
                              leading: Icon(
                                Icons.lock_open,
                                color: Colors.red,
                              ),
                              trailing: Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.grey,
                                size: 16.0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    //*****************End Child Account
                  ],
                ),
              ),
        Container(
            padding: EdgeInsets.only(right: 10.0, left: 10.0),
             child: Divider(
                color: Colors.grey[500],
              )
        ),
              Container(
                padding: EdgeInsets.only(right: 10.0, left: 10.0),
                child:  Column(
                  children: <Widget>[
                    InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => new Category()));
                      },
                      child: ListTile(
                        title: Text(
                          "قائمة المأكولات",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20.0,
                          ),
                        ),
                        leading: Icon(
                          Icons.lunch_dining,
                          color: Colors.red,
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.grey,
                          size: 16.0,
                        ),
                      ),
                    ),
                    Divider(
                      color: Colors.grey[500],
                    )
                  ],

                ),
              ),
              Container(
                padding: EdgeInsets.only(right: 10.0, left: 10.0),
                child:  Column(
                    children: <Widget>[
                    InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => new Favorite()));
                    },
                child: ListTile(
                        title: Text(
                          "المفضلة",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20.0,
                          ),
                        ),
                        leading: Icon(
                          Icons.favorite,
                          color: Colors.red,
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.grey,
                          size: 16.0,
                        ),
                      ),
                    ),
                      Divider(
                        color: Colors.grey[500],
                      )
                    ],

                ),
              ),
              Container(
                padding: EdgeInsets.only(right: 10.0, left: 10.0),
                child:  Column(
                  children: <Widget>[
                    InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> new Shopping()));
                      },
                      child: ListTile(
                        title: Text(
                          "سلة التسوق",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20.0,
                          ),
                        ),
                        leading: Icon(
                          Icons.history,
                          color: Colors.red,
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.grey,
                          size: 16.0,
                        ),
                      ),
                    ),
                    Divider(
                      color: Colors.grey[500],
                    )
                  ],

                ),
              ),
              Container(
                padding: EdgeInsets.only(right: 10.0, left: 10.0),
                child:  Column(
                  children: <Widget>[
                    InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> new Bill()));
                      },
                      child: ListTile(
                        title: Text(
                          "طلباتي",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20.0,
                          ),
                        ),
                        leading: Icon(
                          Icons.history,
                          color: Colors.red,
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.grey,
                          size: 16.0,
                        ),
                      ),
                    ),
                    Divider(
                      color: Colors.grey[500],
                    )
                  ],

                ),
              ),
              Container(
                padding: EdgeInsets.only(right: 10.0, left: 10.0),
                child:  Column(
                  children: <Widget>[
                    InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> new Tracking()));
                      },
                      child: ListTile(
                        title: Text(
                          "تتبع الطلب",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20.0,
                          ),
                        ),
                        leading: Icon(
                          Icons.history,
                          color: Colors.red,
                        ),
                        trailing: Icon(
                          Icons.drive_eta,
                          color: Colors.grey,
                          size: 16.0,
                        ),
                      ),
                    ),
                    Divider(
                      color: Colors.grey[500],
                    )
                  ],

                ),
              ),
              Container(
                padding: EdgeInsets.only(right: 10.0, left: 10.0),
                child:  Column(
                  children: <Widget>[
                    InkWell(
                      onTap: () {},
                      child: ListTile(
                        title: Text(
                          "من نحن",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20.0,
                          ),
                        ),
                        leading: Icon(
                          Icons.message,
                          color: Colors.red,
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.grey,
                          size: 16.0,
                        ),
                      ),
                    ),
                    Divider(
                      color: Colors.grey[500],
                    )
                  ],

                ),
              ),
              Container(
                padding: EdgeInsets.only(right: 10.0, left: 10.0),
                child:  Column(
                  children: <Widget>[
                    InkWell(
                      onTap: () {},
                      child: ListTile(
                        title: Text(
                          "مركز الدعم",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20.0,
                          ),
                        ),
                        leading: Icon(
                          Icons.phone,
                          color: Colors.red,
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.grey,
                          size: 16.0,
                        ),
                      ),
                    ),
                    Divider(
                      color: Colors.grey[500],
                    )
                  ],

                ),
              ),
              Container(
                padding: EdgeInsets.only(right: 10.0, left: 10.0),
                child:  Column(
                  children: <Widget>[
                    InkWell(
                      onTap: () {
                        Logout(context);
                      },
                      child: ListTile(
                        title: Text(
                          "تسجيل الخروج",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20.0,
                          ),
                        ),
                        leading: Icon(
                          Icons.phone,
                          color: Colors.red,
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.grey,
                          size: 16.0,
                        ),
                      ),
                    ),
                    Divider(
                      color: Colors.grey[500],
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
