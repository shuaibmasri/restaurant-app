import 'dart:async';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:manager_app/Pages/categories/add.dart';
import 'package:manager_app/Pages/component/progress.dart';
import 'package:manager_app/Pages/config.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'package:manager_app/Pages/provider/loading.dart';
import 'package:manager_app/Pages/categories/category_data.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';



class Categories extends StatefulWidget {
  @override
  _CategoriesState createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  late ScrollController myScroll;
  late GlobalKey<RefreshIndicatorState> refreshKey;
  bool loadingList = false;
  int i = 0;
  void getCategoriesData(int count,String strSearch ) async {
    loadingList = true;
   setState(() {});
   if(count == 0){
     categoryList!.clear();
   }
    List? arr = await getData(count,"category/readcategory.php",strSearch,"");
    for (int i = 0; i < arr!.length; i++) {
      categoryList!.add(new CategoryData(
        cat_id: arr[i]["cat_id"],
        cat_name: arr[i]["cat_name"],
        cat_name_en: arr[i]["cat_name_en"],
        cat_regdate: arr[i]["cat_regdate"],
        cat_thumbnail: arr[i]["cat_thumbnail"],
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
    categoryList!.clear();
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //categoryList = new List<CategoryData>();
    myScroll = new ScrollController();
    refreshKey = GlobalKey<RefreshIndicatorState>();
    getCategoriesData(0,"");

    myScroll.addListener(() {
      if (myScroll.position.pixels == myScroll.position.maxScrollExtent) {
        i += 10;
        getCategoriesData(i,"");
        print("Scroll");
      }
    });
  }

  Icon _searchIcon = new Icon(Icons.search);
  Widget _appBarTitle = new Text("إدارة الفئات");

  void _searchPressed(LoadingController myProv){
    if(_searchIcon.icon == Icons.search){
      this._searchIcon = new Icon(Icons.close);
      this._appBarTitle = new TextField(
        style: TextStyle(color: Colors.white),
        decoration: new InputDecoration(
          prefixIcon: Icon(Icons.search),
          hintText: "ابحث..."
        ),
        onChanged: (text){
          print(text);
          i= 0;
          categoryList!.clear();
          getCategoriesData(0,text);
          myProv.add_loading();
        },
      );
    }
    else{
      this._searchIcon = new Icon(Icons.search);
      this._appBarTitle = new Text("البحث باسم الفئة");
    }
    myProv.add_loading();
  }
  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<LoadingController>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title:_appBarTitle,
        centerTitle: true,
        actions: [
          Container(
            padding: EdgeInsets.all(10.0),
            child: GestureDetector(
              onTap: (){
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
          categoryList!.clear();
          getCategoriesData(0,"");
        },
        key: refreshKey,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Stack(
            children: [
              Container(
                margin: EdgeInsets.only(top: 0.0),
                child: ListView.builder(
                    itemCount: categoryList!.length,
                    itemBuilder: (BuildContext context, int index) {
                      final item = categoryList![index];
                      return Dismissible(
                        key: Key(item.cat_id),
                        direction: DismissDirection.startToEnd,
                        child: Singlecategory(
                          onGoBack: onGoBack,
                          cat_index: index,
                          Category: categoryList![index],
                        ),
                        onDismissed: (direction){

                            categoryList!.remove(item);
                            deleteData("cat_id",item.cat_id,"category/delete_category.php");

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
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => AddCategory())).then((value) => onGoBack(value));
                },
                child: Text(
                  "إضافة فئة جديد",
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

// ignore: unnecessary_question_mark
FutureOr onGoBack(dynamic value) async {
    refreshData();
    setState(() {});
  }

  void refreshData() async {
    getCategoriesData(0,"");
  }
}

