// ignore: import_of_legacy_library_into_null_safe
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';
import 'package:restaurant_app/Pages/Product/product_data.dart';
import 'package:restaurant_app/Pages/Product/product_details.dart';
import 'package:restaurant_app/Pages/Tips/generalFunctions.dart';
import 'package:restaurant_app/Pages/provider/loading.dart';

import '../config.dart';

class Favorite extends StatefulWidget {
  @override
  _FavoriteState createState() => _FavoriteState();
}

late List<FoodData> foodList;

class _FavoriteState extends State<Favorite> {
  late ScrollController myScroll;
  late GlobalKey<RefreshIndicatorState> refreshKey;
  bool loadingList = false;
  int i = 0;
  void getFoodsData(int count, String strSearch) async {
    loadingList = true;
    setState(() {});
    List? arr = await getData(
        count, 20, "food/readfood.php", strSearch, "cus_id=$G_Cus_Id_val&");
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
    _appBarTitle = new Text(
      "قائمة المفضلة",
      style: TextStyle(color: Colors.black),
    );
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

  Icon _searchIcon = new Icon(
    Icons.search,
    color: Colors.black,
  );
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
      this._appBarTitle = new Text(
        "البحث باسم الصنف",
        style: TextStyle(color: Colors.black),
      );
    }
    myProv.add_loading();
  }

  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<LoadingController>(context);
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: _appBarTitle,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_forward_ios,
              color: Colors.black,
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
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
        body: Container(
          margin: EdgeInsets.only(top: 10.0),
          child: RefreshIndicator(
            onRefresh: () async {
              i = 0;
              foodList.clear();
              getFoodsData(0, "");
            },
            key: refreshKey,
            child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, childAspectRatio: 0.8),
                controller: myScroll,
                itemCount: foodList.length,
                itemBuilder: (context, index) {
                  return SingleProduct(
                    food_index: index,
                    Food: foodList[index],
                  );
                }),
          ),
        ));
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
    var myProvider = Provider.of<LoadingController>(context);
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => ProductDetails(food: Food,)));
      },
      child: new Container(
        margin: EdgeInsets.all(5.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5.0),
        ),
        padding: EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            GestureDetector(
              onTap:(){
                deleteData("fav_id", Food.fav_id, "favorite/delete_favorite.php");
                foodList.removeAt(food_index);
                myProvider.add_loading();
              },
              child: new Container(
                alignment: Alignment.topRight,
                child: Icon(
                  Icons.delete,
                  color: Colors.red,
                ),
              ),
            ),
            new Container(
              width: MediaQuery.of(context).size.width / 2,
              height: MediaQuery.of(context).size.width / 2 - 70,
              child: CachedNetworkImage(
                imageUrl: imagesFood +
                    (Food.food_thumbnail == ""
                        ? "def.png"
                        : Food.food_thumbnail),
                imageBuilder: (context, imageProvider) => Container(
                  width: 80.0,
                  height: 80.0,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                          image: imageProvider, fit: BoxFit.cover)),
                ),
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            Expanded(
              child: new Text(
                Food.food_name,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.0),
              ),
            ),
            new Row(
              children: <Widget>[
                new Text(Food.food_price),
                new Expanded(child: Text("")),
                new Text(Food.food_id),
                new Icon(
                  Icons.star_border,
                  color: Colors.yellow,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
