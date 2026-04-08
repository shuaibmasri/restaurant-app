import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/Pages/Tips/generalFunctions.dart';
import 'package:restaurant_app/Pages/home/home.dart';
import 'package:restaurant_app/Pages/provider/cart.dart';
import 'package:restaurant_app/Pages/provider/item.dart';

import '../config.dart';

class Shopping extends StatefulWidget {
  @override
  _ShoppingState createState() => _ShoppingState();
}

class _ShoppingState extends State<Shopping> {
  Widget HeaderBuild() {
    return Container(
      padding: EdgeInsets.all(15.0),
      child: Row(
        children: <Widget>[
          //**************Back Icon
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: Colors.grey[100],
                    spreadRadius: 1,
                    blurRadius: 1,
                    offset: Offset(0, 1))
              ],
              borderRadius: BorderRadius.circular(15),
            ),
            child: IconButton(
              icon: Icon(
                Icons.arrow_back_ios,
                color: Colors.red,
              ),
              onPressed: () {},
            ),
          ),
          //************* Free Space
          Expanded(
            child: Text(""),
          ),
        ],
      ),
    );
  }

  var product_arr = [];
void saveCart(context, Cart myProv) async{
 Map arr = {
   "data": myProv.getStringCart(),
   "cus_id": G_Cus_Id_val,
   "bil_address":"",
   "bil_before_note":""
 };
 var result = await SaveData(arr, "bill/insert_bill.php", context,() => Home(), "Insert");
 myProv.clearCart();
}

  void _showSheetMessage(context, Cart myProv) {
    showModalBottomSheet(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15.0),
                topRight: Radius.circular(15.0))),
        context: context,
        builder: (BuildContext bc) {
          return Container(
            child: ListView(
              children: <Widget>[
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      margin: EdgeInsets.only(top: 30.0, bottom: 10.0),
                      child: Icon(
                        Icons.done,
                        color: Colors.red,
                        size: 50.0,
                      ),
                    ),
                    new Text(
                      "شكراُ على طلبك",
                      style: TextStyle(
                          color: Colors.red,
                          fontSize: 25.0,
                          fontWeight: FontWeight.bold),
                    ),
                    new Text(
                      "يمكنك تتبع الطلب الخاص بك من خلال النقر على الإيقونة أسفل",
                      style: TextStyle(color: Colors.red, fontSize: 16.0),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 50.0),
                      child: MaterialButton(
                        child: Container(
                          margin: EdgeInsets.all(15.0),
                          width: MediaQuery.of(context).size.width,
                          child: Text(
                            "متابعة الطلب",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 20.0),
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(15.0),
                          ),
                        ),
                        onPressed: (){
                          saveCart(context, myProv);
                        },
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 5.0),
                      child: Container(
                        margin: EdgeInsets.all(15.0),
                        width: MediaQuery.of(context).size.width,
                        child: Text(
                          "العودة الى قائمة المأكولات",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 20.0),
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<Cart>(context);
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Stack(
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(top: 60.0),
              child: ListView.builder(
                  itemCount: myProvider.listItems().length,
                  itemBuilder: (BuildContext context, int index) {
                    return SingleProduct(
                     index: index,
                      item: myProvider.listItems()[index]
                    );
                  }),
            ),
            Positioned(
              child: HeaderBuild(),
            )
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 228.0,
        child: Column(
          children: <Widget>[
            Card(
              child: Container(
                padding: EdgeInsets.all(5.0),
                child: Column(
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Text("إجمالي المبلغ"),
                        Expanded(child: Text("")),
                        Text(myProvider.getTotalItemsPrice().toString()),
                      ],
                    ),
                    Divider(
                      color: Colors.black,
                    ),
                    Row(
                      children: <Widget>[
                        Text("رسوم التوصيل"),
                        Expanded(child: Text("")),
                        Text("0"),
                      ],
                    ),
                    Divider(
                      color: Colors.black,
                    ),
                    Row(
                      children: <Widget>[
                        Text("الإجمالي الكلي"),
                        Expanded(child: Text("")),
                        Text(myProvider.getTotalItemsPrice().toString()),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Container(
              child: GestureDetector(
                onTap: () {},
                child: Row(
                  children: <Widget>[
                    SizedBox(
                      width: MediaQuery.of(context).size.width / 5,
                    ),
                    Text(
                      "إضافة الى السلة",
                      style: TextStyle(color: Colors.white, fontSize: 24.0),
                    ),
                    SizedBox(
                      width: 10.0,
                    ),
                    Icon(
                      Icons.shopping_cart_sharp,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
              padding: EdgeInsets.only(left: 50.0, right: 30.0),
              margin: EdgeInsets.only(bottom: 3.0, left: 3.0, right: 3.0),
              height: 50.0,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(40),
              ),
            ),
            Container(
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: (){
                  _showSheetMessage(context,myProvider);
                },
                child: Text(
                  "تأكيد الطلب",
                  style: TextStyle(color: Colors.white, fontSize: 24.0),
                ),
              ),
              padding: EdgeInsets.only(left: 50.0, right: 30.0),
              margin: EdgeInsets.only(bottom: 3.0, left: 3.0, right: 3.0),
              height: 50.0,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(40),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SingleProduct extends StatelessWidget {
  final int index;
  final Item item;

  SingleProduct(
      {this.index,
      this.item});
  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<Cart>(context);
    return Card(
      child: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.topRight,
            child: Icon(
              Icons.delete,
              color: Colors.red,
            ),
          ),
          Container(
            child: ListTile(
              title: Text(
                item.ite_name,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
              ),
              subtitle: Text(item.ite_price.toString()),
              leading: new Container(
                margin: EdgeInsets.only(right: 5.0),
                width: 100.0,
                height: 100.0,
                child: CachedNetworkImage(
                  imageUrl: imagesFood +
                      (item.ite_image == null || item.ite_image == ""
                          ? "def.png"
                          : item.ite_image),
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
              trailing: Container(
                width: 70.0,
                child: Row(
                  children: <Widget>[
                    GestureDetector(
                      onTap: (){
                        myProvider.add_cart(item);
                      },
                      child: Container(
                        padding: EdgeInsets.all(5.0),
                        child: FaIcon(
                          FontAwesomeIcons.plus,
                          color: Colors.white,
                          size: 16.0,
                        ),
                        decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(5.0)),
                      ),
                    ),
                    Expanded(
                      child: new Text(
                        myProvider.getCountByItem(item).toString(),
                        style: TextStyle(fontSize: 19.0),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    GestureDetector(
                      onTap: (){
                        myProvider.remove_cart(item);
                      },
                      child: Container(
                        padding: EdgeInsets.all(5.0),
                        child: FaIcon(
                          FontAwesomeIcons.minus,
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
