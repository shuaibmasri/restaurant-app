

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_app/Pages/Tips/tips.dart';
import 'package:restaurant_app/Pages/config.dart';

class GetSrart extends StatefulWidget {
  @override
  _GetSrartState createState() => _GetSrartState();
}

class _GetSrartState extends State<GetSrart> {
  @override
  Widget build(BuildContext context) {
    double firstHeight = MediaQuery.of(context).size.height / 3;
    return Scaffold(
      body: Container(
        child: Column(
          children: <Widget>[
            Container(
              height: firstHeight * 2,
              decoration: BoxDecoration(
                  color: Colors.white,
                  image: DecorationImage(
                      image: AssetImage("StartImage"), fit: BoxFit.contain)),
            ),
            Container(
              height: firstHeight,
              padding: EdgeInsets.all(10.0),
              decoration: BoxDecoration(
                  color: primaryColor,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: Offset(0, 3))
                  ],
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  )),
              child: ListView(
                children: <Widget>[
                  Column(
                    textDirection: TextDirection.rtl,
                    children: <Widget>[
                      Text(
                        "ألذ المأكولات",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 24.0,
                            fontWeight: FontWeight.bold),
                      ),
                      Text(
                          "في مطعمك, تجد أشهى وأطيب المأكولات, بإمكانك التصفح",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.0,
                            fontWeight: FontWeight.bold),),
                      Padding(
                        padding: EdgeInsets.all(20.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context){
                              return Tips();
                            }));
                          },
                          child: Container(
                            padding: EdgeInsets.only(right: 30.0,left: 30.0,top: 5.0,bottom: 5.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                            child: new Text("ابدأ من هنا",
                            style: TextStyle(fontSize: 20.0),),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
