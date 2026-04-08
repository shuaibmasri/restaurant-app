import 'dart:convert';
// ignore: import_of_legacy_library_into_null_safe
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'package:manager_app/Pages/provider/loading.dart';
import 'package:manager_app/Pages/deliveries/edit.dart';
import 'package:manager_app/Pages/config.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';

List<DeliveryData>? deliveryList;
String imageDeliveryPath = path_images + "delivery/";

//Single delivery
class DeliveryData {
  // ignore: non_constant_identifier_names
  String del_id;
  // ignore: non_constant_identifier_names
  String del_name;
  // ignore: non_constant_identifier_names
  String del_mobile;
  // ignore: non_constant_identifier_names
  String del_regdate;
  // ignore: non_constant_identifier_names
  String del_thumbnail;
  // ignore: non_constant_identifier_names
  String del_pwd;
  // ignore: non_constant_identifier_names
  String del_note;

  DeliveryData(
      // ignore: non_constant_identifier_names
      {required this.del_id,
      // ignore: non_constant_identifier_names
      required this.del_name,
      // ignore: non_constant_identifier_names
      required this.del_mobile,
      // ignore: non_constant_identifier_names
      required this.del_regdate,
      // ignore: non_constant_identifier_names
      required this.del_thumbnail,
        // ignore: non_constant_identifier_names
        required this.del_pwd,
        // ignore: non_constant_identifier_names
        required this.del_note});
}

// ignore: must_be_immutable
class SingleDelivery extends StatelessWidget {
  // ignore: non_constant_identifier_names
  int del_index;
  // ignore: non_constant_identifier_names
  DeliveryData Delivery;
  // ignore: non_constant_identifier_names
  SingleDelivery({required this.del_index, required this.Delivery});
  @override
  Widget build(BuildContext context) {
    var myprovider = Provider.of<LoadingController>(context);
    return Card(
      child: Column(
        children: <Widget>[
          GestureDetector(
            onTap: () {
              deliveryList!.removeAt(del_index);
              deleteData("del_id", Delivery.del_id,
                  "delivery/delete_delivery.php");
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
              leading: Delivery.del_thumbnail == ""
                  ? CachedNetworkImage(
                imageUrl: imageDeliveryPath + "def.png",
                placeholder: (context, url) =>
                    CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              )
                  : CachedNetworkImage(
                      imageUrl: imageDeliveryPath + Delivery.del_thumbnail,
                      placeholder: (context, url) =>
                          CircularProgressIndicator(),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
              title: Text(
                Delivery.del_name,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ignore: unnecessary_null_comparison
                  Delivery.del_regdate != null?
                  Text(Delivery.del_regdate):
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
                                builder: (context) => EditDelivery(
                                     del_index: del_index,
                                     Delivery: Delivery,
                                    )));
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
