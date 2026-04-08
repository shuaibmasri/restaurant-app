import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:manager_app/Pages/component/progress.dart';
import 'package:manager_app/Pages/config.dart';
import 'package:manager_app/Pages/deliveries/add.dart';
import 'package:manager_app/Pages/deliveries/delivery_data.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'package:manager_app/Pages/provider/loading.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';

class Deliveries extends StatefulWidget {
  // ignore: non_constant_identifier_names
  final String? cat_id;
  // ignore: non_constant_identifier_names
  final String? cat_name;
  // ignore: non_constant_identifier_names
  Deliveries({this.cat_id, this.cat_name});
  @override
  _DeliveriesState createState() => _DeliveriesState();
}

class _DeliveriesState extends State<Deliveries> {
  late ScrollController myScroll;
  late GlobalKey<RefreshIndicatorState> refreshKey;
  bool loadingList = false;
  int i = 0;
  void getDeliveriesData(int count, String strSearch) async {
    loadingList = true;
    setState(() {});
    List? arr = await getData(
        count, "delivery/readdelivery.php", strSearch, "cat_id=${widget.cat_id}&");
    for (int i = 0; i < arr!.length; i++) {
      deliveryList!.add(new DeliveryData(
        del_id: arr[i]["del_id"],
        del_name: arr[i]["del_name"],
        del_mobile: arr[i]["del_mobile"],
        del_regdate: arr[i]["del_regdate"],
        del_thumbnail: arr[i]["del_thumbnail"],
        del_pwd: arr[i]["del_pwd"],
        del_note: arr[i]["del_note"],
      ));
    }
    loadingList = false;
    setState(() {});
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    myScroll.dispose();
    deliveryList!.clear();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // ignore: unnecessary_null_comparison
    _appBarTitle =  widget.cat_name != null || widget.cat_name != ""
        ? new Text(widget.cat_name!)
        : new Text("إدارة موصلي الطلبات");
    //deliveryList = new List<DeliveryData>();
    myScroll = new ScrollController();
    refreshKey = GlobalKey<RefreshIndicatorState>();
    getDeliveriesData(0, "");

    myScroll.addListener(() {
      if (myScroll.position.pixels == myScroll.position.maxScrollExtent) {
        i += 10;
        getDeliveriesData(i, "");
        print("Scroll");
      }
    });
  }

  Icon _searchIcon = new Icon(Icons.search);
  late Widget _appBarTitle;

  void _searchPressed(LoadingController myProv) {
    if (_searchIcon.icon == Icons.search) {
      this._searchIcon = new Icon(Icons.close);
      this._appBarTitle = new TextField(
        style: TextStyle(color: Colors.white),
        decoration: new InputDecoration(
            prefixIcon: Icon(Icons.search), hintText: "ابحث..."),
        onChanged: (text) {
          print(text);
          i = 0;
          deliveryList!.clear();
          getDeliveriesData(0, text);
          myProv.add_loading();
        },
      );
    } else {
      this._searchIcon = new Icon(Icons.search);
      this._appBarTitle = new Text("البحث باسم الموصل");
    }
    myProv.add_loading();
  }

  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<LoadingController>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: _appBarTitle,
        centerTitle: true,
        actions: [
          Container(
            padding: EdgeInsets.all(10.0),
            child: GestureDetector(
              onTap: () {
                _searchPressed(myProvider);
              },
              child: _searchIcon,
            ),
          )
        ],
      ),
      backgroundColor: Colors.grey[50],
      body: RefreshIndicator(
        onRefresh: () async {
          i = 0;
          deliveryList!.clear();
          getDeliveriesData(0, "");
        },
        key: refreshKey,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Stack(
            children: [
              Container(
                margin: EdgeInsets.only(top: 0.0),
                child: ListView.builder(
                    itemCount: deliveryList!.length,
                    itemBuilder: (BuildContext context, int index) {
                      final item = deliveryList![index];
                      return Dismissible(
                        key: Key(item.del_id),
                        direction: DismissDirection.startToEnd,
                        child: SingleDelivery(
                          del_index: index,
                          Delivery: deliveryList![index],
                        ),
                        onDismissed: (direction) {
                          deliveryList!.remove(item);
                          deleteData(
                              "del_id", item.del_id, "delivery/delete_delivery.php");

                          myProvider.add_loading();
                        },
                      );
                    }),
              ),
              Positioned(
                child: loadingList ? circularProgress() : new Text(""),
                bottom: 0,
                left: MediaQuery.of(context).size.width / 2,
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 50.0,
        child: Column(
          children: <Widget>[
            Container(
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => AddDelivery()));
                },
                child: Text(
                  "إضافة موصل جديد",
                  style: TextStyle(color: Colors.white, fontSize: 24.0),
                ),
              ),
              padding: EdgeInsets.only(left: 50.0, right: 30.0),
              margin: EdgeInsets.only(bottom: 3.0, left: 3.0, right: 3.0),
              height: 40.0,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(40),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
