
// ignore: import_of_legacy_library_into_null_safe
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';
import 'package:restaurant_app/Pages/Product/product_data.dart';
import 'package:restaurant_app/Pages/Product/product_details.dart';
import 'package:restaurant_app/Pages/Tips/generalFunctions.dart';
import 'package:restaurant_app/Pages/component/progress.dart';
import 'package:restaurant_app/Pages/config.dart';
import 'package:restaurant_app/Pages/provider/loading.dart';

class Product extends StatefulWidget {
  // ignore: non_constant_identifier_names
  final String? cat_id;
  // ignore: non_constant_identifier_names
  final String? cat_name;
  // ignore: non_constant_identifier_names
  Product({this.cat_id, this.cat_name});
  @override
  _ProductState createState() => _ProductState();
}
late List<FoodData> foodList;
class _ProductState extends State<Product> {

  late ScrollController myScroll;
  late GlobalKey<RefreshIndicatorState> refreshKey;
  bool loadingList = false;
  int i = 0;
  void getFoodsData(int count, String strSearch) async {
    loadingList = true;
    setState(() {});
    List? arr = await getData(count, 20, "food/readfood.php", strSearch,
        "cat_id=${widget.cat_id}&cus_id=$G_Cus_Id_val&");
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
    _appBarTitle = widget.cat_name != null || widget.cat_name != ""
        ? new Text(
            widget.cat_name!,
            style: TextStyle(color: Colors.black),
          )
        : new Text(
            "إدارة الأصناف",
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
          child: ListView.builder(
              controller: myScroll,
              itemCount: foodList.length,
              itemBuilder: (context, index) {
                return SingleProduct(
                  food_index: index,
                  Food: foodList[index],
                );
              }),
        ),
      ),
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

  bool isLoadingFav = false;
  // ignore: non_constant_identifier_names
  Future<void> SaveFavorite(String favId, String foodId,int foodIndex,context,LoadingController load) async {
    // ignore: unnecessary_null_comparison
    if (favId != null) {
      //delete
       deleteData("fav_id", favId, "favorite/delete_favorite.php");
    } else {
      //Insert
      Map favArr = {
        "cus_id":G_Cus_Id_val,
        "food_id":foodId
      };
      // ignore: non_constant_identifier_names
      Map? ResultArray = await SaveDataList(favArr, "favorite/insert_favorite.php", context, "Insert");
      isLoadingFav = ResultArray != null? true:false;
      if(isLoadingFav){
        foodList[foodIndex].fav_id = ResultArray!["fav_id"];
        load.add_loading();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5.0),
      margin: EdgeInsets.all(5.0),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(5.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => ProductDetails(
                            food: Food,
                          )));
            },
            child: new Container(
              margin: EdgeInsets.only(right: 5.0),
              width: 100.0,
              height: 100.0,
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
              // decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(10.0),
              //     image: DecorationImage(
              //         fit: BoxFit.cover, image: AssetImage(Food.food_thumbnail))),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ProductDetails(
                              food: Food,
                            )));
              },
              child: Container(
                height: 100.0,
                child: new Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    new Text(
                      Food.food_name,
                      style: TextStyle(
                          fontSize: 20.0, fontWeight: FontWeight.bold),
                    ),
                    new RichText(
                      overflow: TextOverflow.clip,
                      maxLines: 2,
                      text: TextSpan(children: [
                        TextSpan(
                          text: Food.food_info,
                          style: TextStyle(fontSize: 16.0, color: Colors.grey),
                        )
                      ]),
                    ),
                  ],
                ),
              ),
            ),
          ),
          //**********************Start Favorite
          Container(
            height: 100.0,
            width: 30.0,
            child: new Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Consumer<LoadingController>(builder: (context, load, child) {
                  return isLoadingFav
                      ? circularProgress()
                      : GestureDetector(
                          onTap: () {
                            SaveFavorite(Food.fav_id, Food.food_id,food_index,context,load);
                          },
                          child: new Icon(
                            // ignore: unnecessary_null_comparison
                            Food.fav_id == null
                                ? Icons.favorite_border
                                : Icons.favorite,
                            color:
                                // ignore: unnecessary_null_comparison
                                Food.fav_id == null ? Colors.black : Colors.red,
                          ),
                        );
                }),
                chickOffer(Food.food_offer),
              ],
            ),
          )
          //**********************End Favorite
        ],
      ),
    );
  }

  Widget chickOffer(String proOffer) {
    return Food.food_offer == "1"
        ? Container(
            padding: EdgeInsets.only(right: 10.0, left: 10.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              color: Colors.red,
            ),
            child: new Text(
              "عرض",
              style: TextStyle(color: Colors.white),
            ))
        : Text("");
  }
}
