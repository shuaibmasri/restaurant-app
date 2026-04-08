import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:image_picker/image_picker.dart';
import 'package:manager_app/Pages/component/progress.dart';
import 'package:manager_app/Pages/config.dart';
import 'package:manager_app/Pages/provider/loading.dart';
import 'package:manager_app/Pages/Foods/Foods.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:toast/toast.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'package:select_form_field/select_form_field.dart';

class AddFood extends StatefulWidget {
  // ignore: non_constant_identifier_names
  final String? cat_id;
  // ignore: non_constant_identifier_names
  AddFood({this.cat_id});
  @override
  _AddFoodState createState() => _AddFoodState();
}

class _AddFoodState extends State<AddFood> {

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
  TextEditingController _controller = new TextEditingController();
  void saveData(context, LoadingController load) async {
    if (!await checkInternetConn()) {
      Toast.show("There is not Internt Connection", context,
          duration: Toast.LENGTH_SHORT, gravity: Toast.BOTTOM);
    }
    load.add_loading();
    if (txtFoodName.text.isNotEmpty &&
        txtFoodName_en.text.isNotEmpty ) {
      isLoading = true;
      load.add_loading();
      Map arr = {
        "cat_id":widget.cat_id,
        "food_name":txtFoodName.text,
        "food_name_en":txtFoodName_en.text,
        "food_price":txtFoodPrice.text,
        "food_offer":txtFoodOffer.text,
        "food_info":txtFoodInfo.text,
        "food_info_en":txtFoodInfo_en.text,
        "food_note":txtFoodNote.text,
      };
      bool resulst = await UploadFileWithData(_image,arr,"food/insert_food.php",context, () => Foods(),"Insert");
      isLoading = resulst;
      load.add_loading();
    } else {
      Toast.show("Please, Fill Data", context,
          duration: Toast.LENGTH_SHORT, gravity: Toast.BOTTOM);
    }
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

  void showSheetGallary(context){
    showModalBottomSheet(context: context, builder: (BuildContext bc){
      return Container(
        child: Wrap(
          children: <Widget>[
            new ListTile(
              leading: new Icon(Icons.image),
              title: new Text("معرض الصور"),
              onTap: (){
                Navigator.pop(context);
                getImageGallary();
              },
            ),
            new ListTile(
              leading: new Icon(Icons.camera),
              title: new Text("الكاميرا"),
              onTap: (){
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
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    txtFoodName.dispose();
    txtFoodName_en.dispose();
  }

  //Items
  final List<Map<String, dynamic>> _items = [
    {
      'value': 'boxValue',
      'label': 'Box Label',
      'icon': Icon(Icons.stop),
    },
    {
      'value': 'circleValue',
      'label': 'Circle Label',
      'icon': Icon(Icons.fiber_manual_record),
      'textStyle': TextStyle(color: Colors.red),
    },
    {
      'value': 'starValue',
      'label': 'Star Label',
      'enable': false,
      'icon': Icon(Icons.grade),
    },
  ];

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
                            child: SelectFormField(
                              controller:_controller,
                              type: SelectFormFieldType.dropdown, // or can be dialog
                              //initialValue: 'circle',
                              icon: Icon(Icons.format_shapes),
                              labelText: 'الفئة',
                              items: _items,
                              onChanged: (val) => print(val),
                              onSaved: (val) => print(val),
                            ),
                          ),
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
                                hintText: "اسم التصيف",
                                border: InputBorder.none,
                              ),
                              validator: (String? value) {
                                if (value!.isEmpty || value.length < 1) {
                                  return 'يجب إدخال اسم التصيف';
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
                                    controller: txtFoodName_en,
                                    decoration: InputDecoration(
                                      hintText: "الإسم الإنجليزي",
                                      border: InputBorder.none,
                                    ),
                                    validator: (String? value) {
                                      if (value!.isEmpty || value.length < 6) {
                                        return 'يحب إدخال الإسم الإنجليزي';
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
                                    keyboardType: TextInputType.number,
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
                              icon: Icon(Icons.image,
                              size: 60.0,
                              color: Colors.orange[400],),
                              onPressed: (){
                                showSheetGallary(context);
                              },
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.all(15.0),
                            // ignore: unnecessary_null_comparison
                            child: _image == null
                              ? new Text("لم يتم تحديد أي صورة")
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
                                    saveData(context, load);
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
