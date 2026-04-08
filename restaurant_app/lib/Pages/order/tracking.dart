import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:timeline_tile/timeline_tile.dart';

class Tracking extends StatefulWidget {
  @override
  _TrackingState createState() => _TrackingState();
}

class _TrackingState extends State<Tracking> {
  Widget getTimeLine() {
    double heightCon = 70.0;
    return Container(
      color: Colors.grey[100],
      margin: EdgeInsets.only(top: 10.0,bottom: 80.0),
      child: Column(
        children: <Widget>[
          new Container(
            height: heightCon,
            child: TimelineTile(
              lineXY: 0.2,
                alignment: TimelineAlign.manual,
                indicatorStyle: IndicatorStyle(height: 1.0),
                endChild: Container(
                  padding: EdgeInsets.all(10.0),
                  child: Row(
                    children: <Widget>[
                      new Text(
                        "إستلام الطلب",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                      new Icon(Icons.restaurant,color: Colors.red,)
                    ],
                  ),
                ),
                //node: null
            ),
          ),
          new Container(
            height:heightCon,
            child: TimelineTile(
              lineXY: 0.2,
              alignment: TimelineAlign.manual,
              indicatorStyle: IndicatorStyle(height: 1.0),
              endChild: Container(
                padding: EdgeInsets.all(10.0),
                child: Row(
                  children: <Widget>[
                    new Text(
                      "تجهيز الطلب",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                    new Icon(Icons.restaurant,color: Colors.red,)
                  ],
                ),
              ),
              //node: null
            ),
          ),
          new Container(
            height: heightCon,
            child: TimelineTile(
              lineXY: 0.2,
              alignment: TimelineAlign.manual,
              indicatorStyle: IndicatorStyle(height: 1.0),
              endChild: Container(
                padding: EdgeInsets.all(10.0),
                child: Row(
                  children: <Widget>[
                    new Text(
                      "الطلب جاهز",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                    new Icon(Icons.restaurant,color: Colors.red,)
                  ],
                ),
              ),
              //node: null
            ),
          ),
          new Container(
            height: heightCon,
            child: TimelineTile(
              lineXY: 0.2,
              alignment: TimelineAlign.manual,
              indicatorStyle: IndicatorStyle(height: 1.0),
              endChild: Container(
                padding: EdgeInsets.all(10.0),
                child: Row(
                  children: <Widget>[
                    new Text(
                      "الطلب في الطريق",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                    new Icon(Icons.restaurant,color: Colors.red,)
                  ],
                ),
              ),
              //node: null
            ),
          ),
          new Container(
            height: heightCon,
            child: TimelineTile(
              lineXY: 0.2,
              alignment: TimelineAlign.manual,
              indicatorStyle: IndicatorStyle(height: 1.0),
              endChild: Container(
                padding: EdgeInsets.all(10.0),
                child: Row(
                  children: <Widget>[
                    new Text(
                      "تم تسليم الطلب",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                    new Icon(Icons.restaurant,color: Colors.red,)
                  ],
                ),
              ),
              //node: null
            ),
          ),
        ],
      ),
    );
  }

  Widget getDeliveryInfo() {
    return Container(
      child: ListTile(
        title: Text(
          "شعيب المصري",
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 18.0, color: Colors.black),
        ),
        subtitle: Text("موصل طلبات"),
        leading: Container(
          width: MediaQuery.of(context).size.width / 4,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.0),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage("assets/images/user/me.jpg"),
              )),
        ),
        trailing: Container(
          width: MediaQuery.of(context).size.width / 4,
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  new Icon(
                    Icons.star_border,
                    color: Colors.red,
                  ),
                  new Text(
                    "4.0",
                    style: TextStyle(color: Colors.red),
                  ),
                ],
              ),
              new Text(
                "44444.0",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            "تتبع حالة الطلب",
            style: TextStyle(color: Colors.black),
          ),
          leading: InkWell(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Icon(
              Icons.arrow_forward_ios,
              color: Colors.black,
            ),
          ),
          actions: <Widget>[
            InkWell(
              onTap: () {},
              child: Row(
                children: <Widget>[
                  new Text(
                    "محادثة",
                    style: TextStyle(color: Colors.red, fontSize: 20.0),
                  ),
                  new Icon(
                    Icons.chat,
                    color: Colors.red,
                  )
                ],
              ),
            )
          ],
        ),
        body: ListView(
          children: <Widget>[
            Padding(padding: EdgeInsets.only(top: 30.0)),
            new Text(
              "وقت استلام الطلب",
              style: TextStyle(fontSize: 25.0, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            new Text(
              "05:30:00",
              style: TextStyle(
                  fontSize: 25.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.red),
              textAlign: TextAlign.center,
            ),
            Padding(
              padding: EdgeInsets.only(top: 15.0),
              child: Divider(
                color: Colors.grey[200],
              ),
            ),
            getDeliveryInfo(),
            getTimeLine(),
          ],
        ),
      bottomNavigationBar: Container(
        child: MaterialButton(
          onPressed: (){},
          child: Container(
            padding: EdgeInsets.all(5.0),
            margin: EdgeInsets.only(bottom: 10.0),
            width: MediaQuery.of(context).size.width,
            child: new Text("ألغاء الطلب",
            style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16.0),
            textAlign: TextAlign.center,),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
        ),
      )

    );
  }
}
