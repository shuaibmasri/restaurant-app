import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:manager_app/Pages/foods/foods.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'package:manager_app/Pages/provider/loading.dart';
import 'package:manager_app/Pages/categories/edit.dart';
import 'package:manager_app/Pages/categories/categories.dart';
import 'package:http/http.dart' as http;
import 'package:manager_app/Pages/config.dart';
import 'package:provider/provider.dart';

List<CategoryData>? categoryList;
String imageCategoryPath = path_images + "category/";

//Single Category
class CategoryData {
  // ignore: non_constant_identifier_names
  String cat_id;
  // ignore: non_constant_identifier_names
  String cat_name;
  // ignore: non_constant_identifier_names
  String cat_name_en;
  // ignore: non_constant_identifier_names
  String cat_regdate;
  // ignore: non_constant_identifier_names
  String cat_thumbnail;

  CategoryData(
      // ignore: non_constant_identifier_names
      {required this.cat_id,
      // ignore: non_constant_identifier_names
      required this.cat_name,
      // ignore: non_constant_identifier_names
      required this.cat_name_en,
      // ignore: non_constant_identifier_names
      required this.cat_regdate,
      // ignore: non_constant_identifier_names
      required this.cat_thumbnail});
}

// ignore: must_be_immutable
class Singlecategory extends StatelessWidget {
  final Function(dynamic) onGoBack;
  // ignore: non_constant_identifier_names
  int cat_index;
  // ignore: non_constant_identifier_names
  CategoryData Category;
  // ignore: non_constant_identifier_names
  Singlecategory({required this.cat_index, required this.Category,required this.onGoBack});
  @override
  Widget build(BuildContext context) {
    var myprovider = Provider.of<LoadingController>(context);
    return Card(
      child: Column(
        children: <Widget>[
          GestureDetector(
            onTap: () {
              categoryList!.removeAt(cat_index);
              deleteData("cat_id", Category.cat_id,
                  "category/delete_category.php");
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
              leading: Category.cat_thumbnail ==""
                  ? CachedNetworkImage(
                imageUrl: imageCategoryPath + "def.png",
                placeholder: (context, url) =>
                    CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              )
                  : CachedNetworkImage(
                      imageUrl: imageCategoryPath + Category.cat_thumbnail,
                      placeholder: (context, url) =>
                          CircularProgressIndicator(),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
              title: Text(
                Category.cat_name,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ignore: unnecessary_null_comparison
                  Category.cat_regdate != null?
                  Text(Category.cat_regdate):
                Text(""),
                  GestureDetector(
                    child: new Text("اضافة صنف"),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Foods(
                                cat_id: Category.cat_id,
                                cat_name: Category.cat_name,
                              )));
                    },
                  ),
                ],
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
                                builder: (context) => EditCategory(
                                      cat_index: cat_index,
                                      categories: Category,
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
