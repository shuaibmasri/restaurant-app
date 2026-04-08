import 'dart:ui';
import 'dart:io';

// ignore: import_of_legacy_library_into_null_safe
import 'package:cached_network_image/cached_network_image.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:manager_app/Pages/component/progress.dart';
import 'package:manager_app/Pages/config.dart';
import 'package:manager_app/Pages/foods/food_data.dart';
import 'package:manager_app/Pages/foods/foods.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'package:manager_app/Pages/provider/loading.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:toast/toast.dart';

// ignore: must_be_immutable
class EditFood extends StatefulWidget {
  // ignore: non_constant_identifier_names
  int food_index;
  FoodData foods;

  // ignore: non_constant_identifier_names
  EditFood({required this.food_index, required this.foods});
  @override
  _EditFoodState createState() => _EditFoodState();
}

class _EditFoodState extends State<EditFood> {
  bool isLoading = false;
  // ignore: non_constant_identifier_names
  bool CheckActive = false;
  var _formKey = GlobalKey<FormState>();
  TextEditingController txtFoodName = new TextEditingController();
  // ignore: non_constant_identifier_names
  TextEditingController txtFoodName_en = new TextEditingController();
  TextEditingController txtFoodPrice = new TextEditingController();
  TextEditingController txtFoodOffer = new TextEditingController();
  TextEditingController txtFoodInfo = new TextEditingController();
  // ignore: non_constant_identifier_names
  TextEditingController txtFoodInfo_en = new TextEditingController();
  TextEditingController txtFoodNote = new TextEditingController();
  void updateData(context, LoadingController load) async {
    if (!await checkInternetConn()) {
      Toast.show("There is not Internt Connection", context,
          duration: Toast.LENGTH_SHORT, gravity: Toast.BOTTOM);
    }
    //bool chickValid = _formKey.currentState.validate();
    load.add_loading();
    if (txtFoodName.text.isNotEmpty && txtFoodName_en.text.isNotEmpty) {
      isLoading = true;
      load.add_loading();
      Map arr = {
        "food_id": widget.foods.food_id,
        "food_name": txtFoodName.text,
        "food_name_en": txtFoodName_en.text,
        "food_price":txtFoodPrice.text,
        "food_offer":txtFoodOffer.text,
        "food_info":txtFoodInfo.text,
        "food_info_en":txtFoodInfo_en.text,
        "food_note":txtFoodNote.text,
      };
      print("Yes1");
      bool resulst = await UploadFileWithData(
          _image,
          arr,
          "Food/update_Food.php",
          context,
          () => Foods(),
          "Update");

      foodList[widget.food_index].food_name = txtFoodName.text;
      isLoading = resulst;
      load.add_loading();
    } else {
      Toast.show("Please, Fill Data", context,
          duration: Toast.LENGTH_SHORT, gravity: Toast.BOTTOM);
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    txtFoodName.dispose();
    txtFoodName_en.dispose();
  }

  String imageEdit = "";
  void initState() {
    // TODO: implement initState
    super.initState();
    txtFoodName.text = widget.foods.food_name;
    txtFoodName_en.text = widget.foods.food_name_en;
    imageEdit = widget.foods.food_thumbnail == ""
        ? ""
        : path_images + "Food/" + widget.foods.food_thumbnail;
  }

  late File _image;
  final picker = ImagePicker();

  Future getImageGallary() async {
    final pickedFile = await picker.getImage(source: ImageSource.gallery);

    setState(() {
      // ignore: unnecessary_null_comparison
      if (pickedFile != null) {
        _image = File(pickedFile.path);
      } else {
        print('No image selected.');
      }
    });
  }

  Future getImageCamera() async {
    final pickedFile = await picker.getImage(source: ImageSource.camera);

    setState(() {
      // ignore: unnecessary_null_comparison
      if (pickedFile != null) {
        _image = File(pickedFile.path);
      } else {
        print('No image selected.');
      }
    });
  }

  void showSheetGallary(context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return Container(
            child: Wrap(
              children: <Widget>[
                new ListTile(
                  leading: new Icon(Icons.image),
                  title: new Text("معرض الصور"),
                  onTap: () {
                    Navigator.pop(context);
                    getImageGallary();
                  },
                ),
                new ListTile(
                  leading: new Icon(Icons.camera),
                  title: new Text("الكاميرا"),
                  onTap: () {
                    Navigator.pop(context);
                    getImageCamera();
                  },
                )
              ],
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text("إضافة صنف جديد"),
        centerTitle: true,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.only(top: 30.0),
          child: Column(
            children: <Widget>[
              Consumer<LoadingController>(builder: (context, load, child) {
                return Expanded(
                  child: Form(
                      key: _formKey,
                      child: ListView(
                        children: <Widget>[
                          Container(
                            margin: EdgeInsets.only(bottom: 20.0),
                            padding: EdgeInsets.only(right: 20.0, left: 20.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25.0),
                            ),
                            child: TextFormField(
                              controller: txtFoodName,
                              decoration: InputDecoration(
                                hintText: "اسم الصنف",
                                border: InputBorder.none,
                              ),
                              validator: (String? value) {
                                if (value!.isEmpty || value.length < 1) {
                                  return 'يجب إدخال اسم الصنف';
                                }
                              },
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(bottom: 10.0),
                            padding: EdgeInsets.only(right: 20.0, left: 20.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25.0),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    keyboardType: TextInputType.number,
                                    controller: txtFoodName_en,
                                    decoration: InputDecoration(
                                      hintText: "الإسم الإنجليزي",
                                      border: InputBorder.none,
                                    ),
                                    validator: (String? value) {
                                      if (value!.isEmpty || value.length < 6) {
                                        return 'يجب إدخال الإسم الإنجليزي';
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(bottom: 10.0),
                            padding: EdgeInsets.only(right: 20.0, left: 20.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25.0),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    keyboardType: TextInputType.number,
                                    controller: txtFoodPrice,
                                    decoration: InputDecoration(
                                      hintText: "السعر",
                                      border: InputBorder.none,
                                    ),
                                    validator: (String? value) {
                                      if (value!.isEmpty || value.length < 6) {
                                        return 'يحب إدخال السعر';
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(bottom: 10.0),
                            padding: EdgeInsets.only(right: 20.0, left: 20.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25.0),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: txtFoodOffer,
                                    decoration: InputDecoration(
                                      hintText: "الخصم",
                                      border: InputBorder.none,
                                    ),

                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(bottom: 10.0),
                            padding: EdgeInsets.only(right: 20.0, left: 20.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25.0),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    maxLines: null,
                                    keyboardType: TextInputType.multiline,
                                    controller: txtFoodInfo,
                                    decoration: InputDecoration(
                                      hintText: "معلومات اضافية",
                                      border: InputBorder.none,
                                    ),
                                    validator: (String? value) {
                                      if (value!.isEmpty || value.length < 6) {
                                        return 'يحب إدخال معلومات اضافية للصنف';
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(bottom: 10.0),
                            padding: EdgeInsets.only(right: 20.0, left: 20.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25.0),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    maxLines: null,
                                    keyboardType: TextInputType.multiline,
                                    controller: txtFoodInfo_en,
                                    decoration: InputDecoration(
                                      hintText: "معلومات باللغة الإنجليزية",
                                      border: InputBorder.none,
                                    ),
                                    validator: (String? value) {
                                      if (value!.isEmpty || value.length < 6) {
                                        return 'يحب إدخال معلومات باللغة الإنجليزية ';
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(bottom: 10.0),
                            padding: EdgeInsets.only(right: 20.0, left: 20.0),
                            child: IconButton(
                              icon: Icon(
                                Icons.image,
                                size: 60.0,
                                color: Colors.orange[400],
                              ),
                              onPressed: () {
                                showSheetGallary(context);
                              },
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.all(15.0),
                            // ignore: unnecessary_null_comparison
                            child: _image == null
                                ? (imageEdit == ""
                                    ? new Text("لم يتم تحديد أي صورة")
                                    : CachedNetworkImage(
                                        imageUrl: imageEdit,
                                        placeholder: (context, url) =>
                                            CircularProgressIndicator(),
                                        errorWidget: (context, url, error) =>
                                            Icon(Icons.error),
                                      ))
                                : new Image.file(
                                    _image,
                                    width: 150.0,
                                    height: 150.0,
                                    fit: BoxFit.cover,
                                  ),
                          ),

                          isLoading
                              ? circularProgress()
                              : MaterialButton(
                                  onPressed: () {
                                    updateData(context, load);
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    width: MediaQuery.of(context).size.width,
                                    margin: EdgeInsets.only(
                                        bottom: 10.0, top: 30.0),
                                    padding: EdgeInsets.all(2.0),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(25.0),
                                    ),
                                    child: Text(
                                      'حفظ',
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 20.0),
                                    ),
                                  ),
                                ),
                        ],
                      )),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
