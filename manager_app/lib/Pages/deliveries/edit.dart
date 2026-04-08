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
import 'package:manager_app/Pages/deliveries/delivery_data.dart';
import 'package:manager_app/Pages/deliveries/deliveries.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'package:manager_app/Pages/provider/loading.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:toast/toast.dart';

class EditDelivery extends StatefulWidget {
  // ignore: non_constant_identifier_names
  int del_index;
  // ignore: non_constant_identifier_names
  DeliveryData Delivery;

  // ignore: non_constant_identifier_names
  EditDelivery({required this.del_index, required this.Delivery});
  @override
  _EditDeliveryState createState() => _EditDeliveryState();
}

class _EditDeliveryState extends State<EditDelivery> {
  bool isLoading = false;
  // ignore: non_constant_identifier_names
  bool CheckActive = false;
  var _formKey = GlobalKey<FormState>();
  TextEditingController txtDelivName = new TextEditingController();
  TextEditingController txtDelivMobile = new TextEditingController();
  TextEditingController txtDelivPwd = new TextEditingController();
  TextEditingController txtDelivNote = new TextEditingController();
  void updateData(context, LoadingController load) async {
    if (!await checkInternetConn()) {
      Toast.show("There is not Internt Connection", context,
          duration: Toast.LENGTH_SHORT, gravity: Toast.BOTTOM);
    }
    load.add_loading();
    if (txtDelivName.text.isNotEmpty && txtDelivMobile.text.isNotEmpty) {
      isLoading = true;
      load.add_loading();
      Map arr = {
        "del_id": widget.Delivery.del_id,
        "del_name": txtDelivName.text,
        "del_mobile": txtDelivMobile.text,
        "del_pwd":txtDelivPwd.text,
        "del_note":txtDelivNote.text,
      };

      bool resulst = await UploadFileWithData(
          _image,
          arr,
          "delivery/update_delivery.php",
          context,
          () => Deliveries(),
          "Update");

      deliveryList![widget.del_index].del_name = txtDelivName.text;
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
    txtDelivName.dispose();
    txtDelivMobile.dispose();
  }

  String imageEdit = "";
  void initState() {
    // TODO: implement initState
    super.initState();
    txtDelivName.text = widget.Delivery.del_name;
    txtDelivMobile.text = widget.Delivery.del_mobile;
    imageEdit = widget.Delivery.del_thumbnail == ""
        ? ""
        : path_images + "delivery/" + widget.Delivery.del_thumbnail;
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
                    getImageGallary();
                  },
                ),
                new ListTile(
                  leading: new Icon(Icons.camera),
                  title: new Text("الكاميرا"),
                  onTap: () {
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
        title: Text("تعديل بيانات الموصل"),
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
                              controller: txtDelivName,
                              decoration: InputDecoration(
                                hintText: "اسم الموصل",
                                border: InputBorder.none,
                              ),
                              validator: (String? value) {
                                if (value!.isEmpty || value.length < 1) {
                                  return 'يجب إدخال اسم الموصل';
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
                                    controller: txtDelivMobile,
                                    decoration: InputDecoration(
                                      hintText: "الموبايل",
                                      border: InputBorder.none,
                                    ),
                                    validator: (String? value) {
                                      if (value!.isEmpty || value.length < 6) {
                                        return 'يجب إدخال الموبايل';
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
                                    controller: txtDelivPwd,
                                    obscureText: true,
                                    decoration: InputDecoration(
                                      hintText: "كلمة المرور",
                                      border: InputBorder.none,
                                    ),
                                    validator: (String? value) {
                                      if (value!.isEmpty || value.length < 6) {
                                        return 'يحب إدخال كلمة المرور';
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
                                    controller: txtDelivNote,
                                    decoration: InputDecoration(
                                      hintText: "تفاصيل",
                                      border: InputBorder.none,
                                    ),
                                    validator: (String? value) {
                                      if (value!.isEmpty || value.length < 6) {
                                        return 'يحب إدخال تفاصيل إضافية لموصل الطلبات';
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
