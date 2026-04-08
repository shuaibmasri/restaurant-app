import 'package:flutter/material.dart';
import 'package:manager_app/Pages/User/account.dart';
import 'package:manager_app/Pages/categories/categories.dart';
import 'package:manager_app/Pages/config.dart';
import 'package:manager_app/Pages/deliveries/deliveries.dart';
import 'package:manager_app/Pages/foods/foods.dart';
import 'package:manager_app/Pages/users/users.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text("إدارة مطعمك"),
        centerTitle: true,
      ),
      endDrawer: Account(),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          children: <Widget>[
            Row(
              children: <Widget>[
                new Expanded(
                    child: GestureDetector(
                        onTap: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Users()));
                        },
                        child: Container(
                          margin: EdgeInsets.all(5.0),
                          padding: EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15.0),
                          ),
                          child: Column(
                            children: <Widget>[
                              Icon(
                                Icons.home,
                                size: 50.0,
                                color: Colors.red,
                              ),
                              new Text(
                                "المستخدمين",
                                style: TextStyle(
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ))),
                new Expanded(
                    child: GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => Categories()));
                  },
                  child: Container(
                    margin: EdgeInsets.all(5.0),
                    padding: EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    child: Column(
                      children: <Widget>[
                        Icon(
                          Icons.category,
                          size: 50.0,
                          color: Colors.blue,
                        ),
                        new Text(
                          "التصنيفات",
                          style: TextStyle(
                              fontSize: 18.0, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                )),
              ],
            ),
            Row(
              children: <Widget>[
                new Expanded(
                    child:GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => Foods()));
                      },
                      child: Container(
                  margin: EdgeInsets.all(5.0),
                  padding: EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15.0),
                  ),
                  child: Column(
                      children: <Widget>[
                        Icon(
                          Icons.fastfood,
                          size: 50.0,
                          color: Colors.red,
                        ),
                        new Text(
                          "المأكولات",
                          style: TextStyle(
                              fontSize: 18.0, fontWeight: FontWeight.bold),
                        ),
                      ],
                  ),
                ),
                    )),
                new Expanded(
                    child:GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => Deliveries()));
                      },
                      child: Container(
                        margin: EdgeInsets.all(5.0),
                        padding: EdgeInsets.all(10.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        child: Column(
                          children: <Widget>[
                            Icon(
                              Icons.delivery_dining,
                              size: 50.0,
                              color: Colors.yellow,
                            ),
                            new Text(
                              "موصلي الطلبات",
                              style: TextStyle(
                                  fontSize: 18.0, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    )),
                new Expanded(
                    child: Container(
                  margin: EdgeInsets.all(5.0),
                  padding: EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  child: Column(
                    children: <Widget>[
                      Icon(
                        Icons.message,
                        size: 50.0,
                        color: Colors.blue,
                      ),
                      new Text(
                        "الطلبات",
                        style: TextStyle(
                            fontSize: 18.0, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                )),
              ],
            ),
            Row(
              children: <Widget>[
                new Expanded(
                    child: Container(
                  margin: EdgeInsets.all(5.0),
                  padding: EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  child: Column(
                    children: <Widget>[
                      Icon(
                        Icons.notifications,
                        size: 50.0,
                        color: Colors.green,
                      ),
                      new Text(
                        "الإشعارات",
                        style: TextStyle(
                            fontSize: 18.0, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                )),
                new Expanded(
                    child: Container(
                  margin: EdgeInsets.all(5.0),
                  padding: EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  child: Column(
                    children: <Widget>[
                      Icon(
                        Icons.access_alarm,
                        size: 50.0,
                        color: Colors.yellow,
                      ),
                      new Text(
                        "طلبات قيد التنفيذ",
                        style: TextStyle(
                            fontSize: 18.0, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
