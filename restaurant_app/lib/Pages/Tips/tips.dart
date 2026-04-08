
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_app/Pages/User/register.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:page_indicator/page_indicator.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Tips extends StatefulWidget {
  @override
  _TipsState createState() => _TipsState();
}

class _TipsState extends State<Tips> {
  var myTips = [
    {
      "title": "افضل المأكولات",
      "info": "اشهى واطيب المأكولات تجدها في مطعمك",
      "image": "assets/images/tips/humburger1.jpg"
    },
    {
      "title": "افضل المأكولات",
      "info": "اشهى واطيب المأكولات تجدها في مطعمك",
      "image": "assets/images/tips/humburger2.jpg"
    },
    {
      "title": "افضل المأكولات",
      "info": "اشهى واطيب المأكولات تجدها في مطعمك",
      "image": "assets/images/tips/humburger3.jpg"
    },
  ];
  @override
  Widget build(BuildContext context) {
    double firstHeight = MediaQuery.of(context).size.height / 6;
    return Scaffold(
      body: Container(
        child: Column(
          children: <Widget>[
            new Container(
              alignment: Alignment.bottomLeft,
              padding: EdgeInsets.only(top: 40.0,left: 30.0),
              child: GestureDetector(
                child: Text(
                  "دخول",
                  style: TextStyle(fontSize: 22.0,color: Colors.red),
                ),
              ),
            ),
            new Container(
              height: firstHeight * 4,
              child: new PageIndicatorContainer(
                shape: IndicatorShape.circle(),
                length: myTips.length,
                align: IndicatorAlign.bottom,
                indicatorColor: Colors.white,
                indicatorSelectorColor: Colors.red,
                child: PageView.builder(
                    physics: AlwaysScrollableScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    itemCount: myTips.length,
                    itemBuilder: (BuildContext context, i) {
                      return SingleTips(
                        title: myTips[i]['title']!,
                        info: myTips[i]['info']!,
                        image: myTips[i]['image']!,
                      );
                    }),
              ),
              decoration: BoxDecoration(
                  color: Colors.white,
                  image: DecorationImage(
                      image: AssetImage("tips1"), fit: BoxFit.contain)),
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(10.0),
                child: ListView(
                  children: <Widget>[
                    Column(
                      textDirection: TextDirection.rtl,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        MaterialButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>Register()));
                          },
                          child: Container(
                            alignment: Alignment.center,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.0),
                              color: Colors.red,
                            ),
                            child: Text(
                              'إنشاء حساب',
                              style:
                                  TextStyle(fontSize: 20.0, color: Colors.white),
                            ),
                          ),
                        ),
                        MaterialButton(
                          onPressed: () {},
                          child: Container(
                            alignment: Alignment.center,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.0),
                              color: Colors.grey[300],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                FaIcon(
                                  FontAwesomeIcons.facebookF,
                                  size: 15.0,
                                  color: Colors.blue,
                                ),
                                Text(
                                  ' المتابعة باستخدام الفيسبوك ',
                                  style: TextStyle(
                                      fontSize: 20.0, color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SingleTips extends StatelessWidget {
  final String title;
  final String info;
  final String image;
  SingleTips({required this.title, required this.info, required this.image});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Expanded(
            child: Container(
          alignment: Alignment.center,
          child: Image.asset(
            image,
            fit: BoxFit.cover,
          ),
        )),
        new Padding(
          padding: EdgeInsets.all(5),
          child: Text(
            title,
            style: TextStyle(
                color: Colors.red, fontSize: 24.0, fontWeight: FontWeight.bold),
          ),
        ),
        new Padding(
          padding: EdgeInsets.only(bottom: 70.0),
          child: Text(
            info,
            style: TextStyle(
                color: Colors.grey,
                fontSize: 16.0,
                fontWeight: FontWeight.bold),
          ),
        )
      ],
    );
  }
}
