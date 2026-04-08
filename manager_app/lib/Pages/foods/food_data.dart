// ignore: import_of_legacy_library_into_null_safe
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'package:manager_app/Pages/provider/loading.dart';
import 'package:manager_app/Pages/foods/edit.dart';
import 'package:manager_app/Pages/config.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';

late List<FoodData> foodList;
String imagefoodPath = path_images + "food/";

//Single food
class FoodData {
  // ignore: non_constant_identifier_names
  String food_id;
  // ignore: non_constant_identifier_names
  String cat_id;
  // ignore: non_constant_identifier_names
  String food_name;
  // ignore: non_constant_identifier_names
  String food_name_en;
  // ignore: non_constant_identifier_names
  String food_regdate;
  // ignore: non_constant_identifier_names
  String food_thumbnail;
  // ignore: non_constant_identifier_names
  String food_price;
  // ignore: non_constant_identifier_names
  String food_offer;
  // ignore: non_constant_identifier_names
  String food_info;
  // ignore: non_constant_identifier_names
  String food_info_en;
  // ignore: non_constant_identifier_names
  String food_note;

  FoodData(
      // ignore: non_constant_identifier_names
      {required this.food_id,
        // ignore: non_constant_identifier_names
        required this.cat_id,
      // ignore: non_constant_identifier_names
      required this.food_name,
      // ignore: non_constant_identifier_names
      required this.food_name_en,
      // ignore: non_constant_identifier_names
      required this.food_regdate,
      // ignore: non_constant_identifier_names
      required this.food_thumbnail,
        // ignore: non_constant_identifier_names
        required this.food_price,
        // ignore: non_constant_identifier_names
        required this.food_offer,
        // ignore: non_constant_identifier_names
        required this.food_info,
        // ignore: non_constant_identifier_names
        required this.food_info_en,
        // ignore: non_constant_identifier_names
        required this.food_note});
}

// ignore: must_be_immutable
class Singlefood extends StatelessWidget {
  final Function(dynamic) onGoBack;
  // ignore: non_constant_identifier_names
  int food_index;
  // ignore: non_constant_identifier_names
  FoodData Food;
  // ignore: non_constant_identifier_names
  Singlefood({required this.food_index, required this.Food,required this.onGoBack});
  @override
  Widget build(BuildContext context) {
    var myprovider = Provider.of<LoadingController>(context);
    return Card(
      child: Column(
        children: <Widget>[
          GestureDetector(
            onTap: () {
              foodList.removeAt(food_index);
              deleteData("food_id", Food.food_id,
                  "food/delete_food.php");
              myprovider.add_loading();
            },
            child: Container(
              alignment: Alignment.topRight,
              child: Icon(
                Icons.delete,
                color: Colors.red,
              ),
            ),
          ),
          Container(
            child: ListTile(
              leading: Food.food_thumbnail == ""
                  ? CachedNetworkImage(
                imageUrl: imagefoodPath + "def.png",
                placeholder: (context, url) =>
                    CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              )
                  : CachedNetworkImage(
                      imageUrl: imagefoodPath + Food.food_thumbnail,
                      placeholder: (context, url) =>
                          CircularProgressIndicator(),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
              title: Text(
                Food.food_name,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ignore: unnecessary_null_comparison
                  Food.food_regdate != null?
                  Text(Food.food_regdate):
                Text("")],
              ),
              trailing: Container(
                width: 30.0,
                child: Row(
                  children: <Widget>[
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => EditFood(
                                     food_index: food_index,
                                     foods: Food,
                                    ))).then(onGoBack);
                      },
                      child: Container(
                        padding: EdgeInsets.all(5.0),
                        child: FaIcon(
                          FontAwesomeIcons.edit,
                          color: Colors.white,
                          size: 16.0,
                        ),
                        decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(5.0)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
