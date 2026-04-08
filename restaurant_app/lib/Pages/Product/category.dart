// ignore: import_of_legacy_library_into_null_safe
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_app/Pages/Product/product.dart';
import 'package:restaurant_app/Pages/Tips/generalFunctions.dart';

import '../config.dart';

class Category extends StatefulWidget {
  @override
  _CategoryState createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  // ignore: non_constant_identifier_names
  var category_arr = [];
  bool loadingCategory = false;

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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCategoryData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "قائمة المأكولات",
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
      ),
      body: Container(
        margin: EdgeInsets.only(top: 10.0),
        child: ListView.builder(
            itemCount: category_arr.length,
            itemBuilder: (BuildContext context, int index) {
              return SingleCategory(
                cat_Id: category_arr[index]["cat_Id"],
                cat_Name: category_arr[index]["cat_Name"],
                cat_Image: category_arr[index]["cat_Image"],
              );
            }),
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
    return Container(
      padding: EdgeInsets.only(right: 10.0),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => new Product(
                            cat_id: cat_Id,
                            cat_name: cat_Name,
                          )));
            },
            child: ListTile(
              leading: Container(
                width: MediaQuery.of(context).size.width / 4,
                height: 80,
                //padding: EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50.0),
                  color: Colors.red[100],
                  // image: DecorationImage(
                  //   fit: BoxFit.fill,
                  //   image: AssetImage(cat_Image),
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
              title: Text(
                cat_Name,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          ),
          Divider(),
        ],
      ),
    );
  }
}
