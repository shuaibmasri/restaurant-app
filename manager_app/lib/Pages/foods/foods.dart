import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:manager_app/Pages/component/progress.dart';
import 'package:manager_app/Pages/config.dart';
import 'package:manager_app/Pages/foods/add.dart';
import 'package:manager_app/Pages/foods/food_data.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'package:manager_app/Pages/provider/loading.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';

class Foods extends StatefulWidget {
  // ignore: non_constant_identifier_names
  final String? cat_id;
  // ignore: non_constant_identifier_names
  final String? cat_name;
  // ignore: non_constant_identifier_names
  Foods({this.cat_id, this.cat_name});
  @override
  _FoodsState createState() => _FoodsState();
}

class _FoodsState extends State<Foods> {
  late ScrollController myScroll;
  late GlobalKey<RefreshIndicatorState> refreshKey;
  bool loadingList = false;
  int i = 0;
  void getFoodsData(int count, String strSearch) async {
    loadingList = true;
    setState(() {});
    List? arr = await getData(
        count, "food/readfood.php", strSearch, "cat_id=${widget.cat_id}&");
    for (int i = 0; i < arr!.length; i++) {
      foodList.add(new FoodData(
        food_id: arr[i]["food_id"],
        cat_id: arr[i]["cat_id"],
        food_name: arr[i]["food_name"],
        food_name_en: arr[i]["food_name_en"],
        food_regdate: arr[i]["food_regdate"],
        food_thumbnail: arr[i]["food_thumbnail"],
        food_price: arr[i]["food_price"],
        food_offer: arr[i]["food_offer"],
        food_info: arr[i]["food_info"],
        food_info_en: arr[i]["food_info_en"],
        food_note: arr[i]["food_note"],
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
    foodList.clear();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _appBarTitle = widget.cat_name != null || widget.cat_name != ""
        ? new Text(widget.cat_name!)
        : new Text("إدارة الأصناف");
    // ignore: deprecated_member_use
    //foodList = new List<FoodData>();
    myScroll = new ScrollController();
    refreshKey = GlobalKey<RefreshIndicatorState>();
    getFoodsData(0, "");

    myScroll.addListener(() {
      if (myScroll.position.pixels == myScroll.position.maxScrollExtent) {
        i += 10;
        getFoodsData(i, "");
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
          foodList.clear();
          getFoodsData(0, text);
          myProv.add_loading();
        },
      );
    } else {
      this._searchIcon = new Icon(Icons.search);
      this._appBarTitle = new Text("البحث باسم الصنف");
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
          foodList.clear();
          getFoodsData(0, "");
        },
        key: refreshKey,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Stack(
            children: [
              Container(
                margin: EdgeInsets.only(top: 0.0),
                child: ListView.builder(
                    itemCount: foodList.length,
                    itemBuilder: (BuildContext context, int index) {
                      final item = foodList[index];
                      return Dismissible(
                        key: Key(item.food_id),
                        direction: DismissDirection.startToEnd,
                        child: foodList.length> 0? Singlefood(
                          onGoBack: onGoBack,
                          food_index: index,
                          Food: foodList[index],
                        ):
                        Center(child: new Text("لا توجد أصناف",style: TextStyle(color: Colors.black,fontSize: 20.0),),),
                        onDismissed: (direction) {
                          foodList.remove(item);
                          deleteData(
                              "food_id", item.food_id, "food/delete_food.php");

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
                          builder: (context) => AddFood(
                                cat_id: widget.cat_id!,
                              ))).then((value) => onGoBack(value));
                },
                child: Text(
                  "إضافة صنف",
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
  void onGoBack(dynamic value) async {
    refreshData();
    setState(() {});
  }

  void refreshData() async {
    getFoodsData(0,"");
  }
}
