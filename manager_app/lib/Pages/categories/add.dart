import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:image_picker/image_picker.dart';
import 'package:manager_app/Pages/component/progress.dart';
import 'package:manager_app/Pages/config.dart';
import 'package:manager_app/Pages/provider/loading.dart';
import 'package:manager_app/Pages/categories/categories.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:toast/toast.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';

class AddCategory extends StatefulWidget {
  @override
  _AddCategoryState createState() => _AddCategoryState();
}

class _AddCategoryState extends State<AddCategory> {
  bool isLoading = false;
  // ignore: non_constant_identifier_names
  bool CheckActive = false;
  var _formKey = GlobalKey<FormState>();
  TextEditingController txtCategoryName = new TextEditingController();
  // ignore: non_constant_identifier_names
  TextEditingController txtCategoryName_en = new TextEditingController();
  void saveData(context, LoadingController load) async {
    if (!await checkInternetConn()) {
      Toast.show("There is not Internt Connection", context,
          duration: Toast.LENGTH_SHORT, gravity: Toast.BOTTOM);
    }
    load.add_loading();
    if (txtCategoryName.text.isNotEmpty &&
        txtCategoryName_en.text.isNotEmpty ) {
      isLoading = true;
      load.add_loading();
      Map arr = {
        "cat_name":txtCategoryName.text,
        "cat_name_en":txtCategoryName_en.text,
      };
      bool resulst = await UploadFileWithData(_image,arr,"category/insert_category.php",context, () => Categories(),"Insert");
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
      return  Container(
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
   void initState() {
     super.initState();
   }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    txtCategoryName.dispose();
    txtCategoryName_en.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text("إضافة فئة جديد"),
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
                              controller: txtCategoryName,
                              decoration: InputDecoration(
                                hintText: "اسم الفئة",
                                border: InputBorder.none,
                              ),
                              // ignore: missing_return
                              validator: (String? value) {
                                if (value!.isEmpty || value.length < 1) {
                                  return 'يجب إدخال اسم الفئة';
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
                                    controller: txtCategoryName_en,
                                    decoration: InputDecoration(
                                      hintText: "الإسم الإنجليزي",
                                      border: InputBorder.none,
                                    ),
                                    // ignore: missing_return
                                    validator: (String? value) {
                                      if (value!.isEmpty || value.length < 1) {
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
