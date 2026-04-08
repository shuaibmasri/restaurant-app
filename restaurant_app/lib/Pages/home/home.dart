import 'dart:ui';

// ignore: import_of_legacy_library_into_null_safe
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';
import 'package:restaurant_app/Pages/Product/product.dart';
import 'package:restaurant_app/Pages/Product/product_data.dart';
import 'package:restaurant_app/Pages/Product/product_details.dart';
import 'package:restaurant_app/Pages/Tips/generalFunctions.dart';
import 'package:restaurant_app/Pages/User/account.dart';
import 'package:restaurant_app/Pages/config.dart';
import 'package:restaurant_app/Pages/provider/loading.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool loadingCategory = false;
  GlobalKey<ScaffoldState> _keyDrawer = GlobalKey<ScaffoldState>();

  // ignore: non_constant_identifier_names
  var category_arr = [];

  void getCategoryData() async {
    loadingCategory = true;
    setState(() {});
    List? arr = await getData(0, 100, "category/readcategory.php", "", "");
    for (int i = 0; i < arr!.length; i++) {
      category_arr.add({
        "cat_id": arr[i]["cat_id"],
        "cat_name": arr[i]["cat_name"],
        "cat_image": arr[i]["cat_thumbnail"] == null
            ? "def.png"
            : arr[i]["cat_thumbnail"]
      });
    }
    loadingCategory = false;
    setState(() {});
  }

  //======================*Food
  late List<FoodData> foodList;
  late ScrollController myScroll;
  late GlobalKey<RefreshIndicatorState> refreshKey;
  bool loadingList = false;
  int i = 0;
  void getFoodsData(int count, String strSearch) async {
    loadingList = true;
    setState(() {});
    List? arr = await getData(
        count, 20, "food/readfood.php", strSearch, "food_offer=1&cus_id=$G_Cus_Id&");
    for (int i = 0; i < arr!.length; i++) {
      foodList.add(new FoodData(
        food_id: arr[i]["food_id"],
        cat_id: arr[i]["cat_id"],
        food_name: arr[i]["food_name"],
        food_name_en: arr[i]["food_name_en"],
        fav_id: arr[i]["fav_id"],
        food_regdate: arr[i]["food_regdate"],
        food_thumbnail: arr[i]["food_thumbnail"],
        food_image: arr[i]["food_image"],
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
    getCategoryData();
    //foodList = new List<FoodData>();
    myScroll = new ScrollController();
    refreshKey = GlobalKey<RefreshIndicatorState>();
    getFoodsData(0, "");

    myScroll.addListener(() {
      if (myScroll.position.pixels == myScroll.position.maxScrollExtent) {
        i += 20;
        getFoodsData(i, "");
        print("Scroll");
      }
    });
  }

  //======================*End Food
  @override
  Widget build(BuildContext context) {
    var myProv = Provider.of<LoadingController>(context);
    return Container(
      child: Scaffold(
          key: _keyDrawer,
          endDrawer: Account(),
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              children: <Widget>[
                Container(
                  alignment: Alignment.bottomRight,
                  margin: EdgeInsets.only(top: 30.0),
                  padding: EdgeInsets.only(right: 15.0),
                  child: Text(
                    'توصيل الطلب الى',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                Row(
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.only(right: 15.0),
                      child: Text(
                        'موقع العميل',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20.0),
                      ),
                    ),
                    IconButton(
                        icon: Icon(
                          Icons.arrow_drop_down,
                          color: Colors.red,
                        ),
                        onPressed: () {}),
                  ],
                ),
                Container(
                  padding: EdgeInsets.all(15.0),
                  child: Row(
                    children: <Widget>[
                      GestureDetector(
                        onTap: () {
                          _keyDrawer.currentState!.openDrawer();
                        },
                        child: new Icon(
                          Icons.menu_outlined,
                          color: Colors.red,
                          size: 40.0,
                        ),
                      ),
                      Expanded(
                          child: Container(
                              padding: EdgeInsets.only(right: 10.0),
                              decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(25.0)),
                              child: TextFormField(
                                decoration: InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "بحث",
                                    suffixIcon: Icon(Icons.search)),
                                onChanged: (text) {
                                  print(text);
                                  i = 0;
                                  foodList.clear();
                                  getFoodsData(0, text);
                                  myProv.add_loading();
                                },
                              ))),
                    ],
                  ),
                ),
                new Container(
                  width: MediaQuery.of(context).size.width,
                  height: 110.0,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: category_arr.length,
                      itemBuilder: (BuildContext context, int index) {
                        return SingleCategory(
                          cat_Id: category_arr[index]["cat_Id"],
                          cat_Name: category_arr[index]["cat_Name"],
                          cat_Image: category_arr[index]["cat_Image"],
                        );
                      }),
                ),
                Expanded(
                  child: new Container(
                    width: MediaQuery.of(context).size.width,
                    child: ListView.builder(
                        itemCount: foodList.length,
                        itemBuilder: (BuildContext context, int index) {
                          return SingleProduct(
                            food_index: index,
                            Food: foodList[index],
                          );
                        }),
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
              currentIndex: 0,
              selectedItemColor: Colors.red,
              selectedFontSize: 14.0,
              unselectedItemColor: Colors.grey,
              unselectedFontSize: 12.0,
              showSelectedLabels: true,
              type: BottomNavigationBarType.fixed,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.notifications,
                    size: 30.0,
                  ),
                  label: "الإشعارات",
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.restaurant_menu,
                    size: 30.0,
                  ),
                  label: "العروض",
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.person,
                    size: 30.0,
                  ),
                  label: "حسابي",
                ),
              ])),
    );
  }
}

// ignore: must_be_immutable
class SingleProduct extends StatelessWidget {
  // ignore: non_constant_identifier_names
  int food_index;
  // ignore: non_constant_identifier_names
  FoodData Food;
  // ignore: non_constant_identifier_names
  SingleProduct({required this.food_index, required this.Food});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ProductDetails(
                      food: Food,
                    )));
      },
      child: new Container(
        padding: EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            new Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height / 4,
              child: CachedNetworkImage(
                imageUrl: imagesFood +
                    (Food.food_thumbnail == ""
                        ? "def.png"
                        : Food.food_thumbnail),
                imageBuilder: (context, imageProvider) => Container(
                  height: 80.0,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.0),
                      image: DecorationImage(
                          image: imageProvider, fit: BoxFit.cover)),
                ),
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            new Text(
              Food.food_name,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.0),
            ),
            new Text(
              Food.food_info,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

class SingleCategory extends StatelessWidget {
  // ignore: non_constant_identifier_names
  final String cat_Id;
  // ignore: non_constant_identifier_names
  final String cat_Name;
  // ignore: non_constant_identifier_names
  final String cat_Image;

  // ignore: non_constant_identifier_names
  SingleCategory({required this.cat_Id, required this.cat_Name, required this.cat_Image});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => new Product(
                      cat_id: cat_Id,
                      cat_name: cat_Name,
                    )));
      },
      child: Container(
        padding: EdgeInsets.only(right: 10.0),
        child: Column(
          children: <Widget>[
            Container(
              width: MediaQuery.of(context).size.width / 4,
              height: 80,
              //padding: EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25.0),
                  color: Colors.red[100]
                  // image: DecorationImage(
                  //   fit: BoxFit.fill,
                  //   image: AssetImage(cat_Image),
                  //
                  // ),
                  ),
              child: cat_Image == ""
                  ? CachedNetworkImage(
                      fit: BoxFit.cover,
                      imageUrl: images_category + "def.png",
                      placeholder: (context, url) =>
                          CircularProgressIndicator(),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    )
                  : CachedNetworkImage(
                      fit: BoxFit.cover,
                      imageUrl: images_category + cat_Image,
                      placeholder: (context, url) =>
                          CircularProgressIndicator(),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
            ),
            Text(
              cat_Name,
              style: TextStyle(fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );
  }
}
