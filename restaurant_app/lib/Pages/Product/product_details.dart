import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/Pages/Product/product_data.dart';
import 'package:restaurant_app/Pages/Shopping/shopping.dart';
import 'package:restaurant_app/Pages/config.dart';
import 'package:restaurant_app/Pages/provider/cart.dart';
import 'package:restaurant_app/Pages/provider/item.dart';

class ProductDetails extends StatefulWidget {
  final FoodData food;
  ProductDetails({@required this.food});
  @override
  _ProductDetailsState createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  Widget HeaderBuild(Cart myProv) {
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
          //********************** Shopping Card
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
            child: Stack(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.shopping_cart_sharp,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => new Shopping()));
                  },
                ),
                Container(
                  alignment: Alignment.center,
                  width: 20.0,
                  height: 20.0,
                  decoration: BoxDecoration(color: Colors.red,borderRadius: BorderRadius.circular(10.0)),
                  child: new Text(
                    myProv.getCountItems().toString(),
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Item item;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    item = new Item(
        ite_id: widget.food.food_id,
        ite_name: widget.food.food_name,
        ite_image: widget.food.food_image,
        ite_price: double.parse(widget.food.food_price));
  }

  int _qty = 0;
  _minusQty(Cart myProv) {
    if (_qty > 0) {
      _qty -= 1;
      myProv.remove_cart(item);
    }
  }

  _plusQty(Cart myProv) {
    _qty += 1;
    myProv.add_cart(item);
  }

  Widget ProductImage(Cart myProv) {
    _qty = myProv.getCountByItem(item);
    return Container(
      padding: EdgeInsets.only(bottom: 10.0),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.grey[100],
              spreadRadius: 1,
              blurRadius: 0,
              offset: Offset(0, 1))
        ],
        borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(50.0),
            bottomRight: Radius.circular(50.0)),
      ),
      child: Column(
        children: <Widget>[
          new Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height / 4,
            child: CachedNetworkImage(
              fit: BoxFit.cover,
              imageUrl: imagesFood +
                  (widget.food.food_thumbnail != null ||
                          widget.food.food_thumbnail != ""
                      ? widget.food.food_thumbnail
                      : "def.png"),
              placeholder: (context, url) => CircularProgressIndicator(),
              errorWidget: (context, url, error) => Icon(Icons.error),
            ),
            // decoration: BoxDecoration(
            //     //borderRadius: BorderRadius.circular(25.0),
            //     image: DecorationImage(
            //         fit: BoxFit.cover,
            //         image: AssetImage("assets/images/products/piza3.jpg"))),
          ),
          Padding(
            padding: EdgeInsets.only(top: 30.0),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              //**************Back Icon
              Container(
                decoration: BoxDecoration(
                  color: Colors.red,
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
                  icon: FaIcon(
                    FontAwesomeIcons.minus,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    _minusQty(myProv);
                  },
                ),
              ),
              //************* Free Space
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  _qty.toString(),
                  style: TextStyle(color: Colors.black, fontSize: 20.0),
                ),
              ),
              //********************** Shopping Card
              Container(
                decoration: BoxDecoration(
                  color: Colors.red,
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
                  icon: FaIcon(
                    FontAwesomeIcons.plus,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    _plusQty(myProv);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<Cart>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Stack(
          children: <Widget>[
            ListView(
              children: <Widget>[
                ProductImage(myProvider),
                Container(
                  padding: EdgeInsets.all(25.0),
                  child: Column(
                    children: <Widget>[
                      new Text(
                        widget.food.food_name != null
                            ? widget.food.food_name
                            : "",
                        style: TextStyle(fontSize: 25.0),
                      ),
                      Row(
                        children: <Widget>[
                          new Text(
                            "السعر",
                            style: TextStyle(
                              fontSize: 20.0,
                            ),
                          ),
                          new Text(
                            widget.food.food_price != null
                                ? widget.food.food_price
                                : "",
                            style: TextStyle(
                                fontSize: 25.0,
                                fontFamily: "Arial",
                                color: Colors.red),
                          ),
                          new Text(
                            currency,
                            style: TextStyle(
                              fontSize: 20.0,
                            ),
                          ),
                        ],
                      ),
                      new Row(
                        children: <Widget>[
                          new Icon(
                            Icons.favorite,
                            color: Colors.red,
                          ),
                          new Text(
                            "5",
                            style: TextStyle(fontSize: 16.0),
                          ),
                          new Expanded(
                            child: Text(""),
                          ),
                          new Icon(
                            Icons.star,
                            color: Colors.orange,
                          ),
                          new Text(
                            "التقييم 5",
                            style: TextStyle(fontSize: 16.0),
                          )
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.only(bottom: 15.0),
                      ),
                      new Text(
                        widget.food.food_info != null
                            ? widget.food.food_info
                            : "",
                        style: TextStyle(fontSize: 16.0, color: Colors.grey),
                      ),
                    ],
                  ),
                )
              ],
            ),
            Positioned(
              child: HeaderBuild(myProvider),
            )
          ],
        ),
      ),
      bottomNavigationBar: Container(
          padding: EdgeInsets.only(left: 50.0, right: 30.0),
          margin: EdgeInsets.only(bottom: 3.0, left: 3.0, right: 3.0),
          height: 75.0,
          decoration: BoxDecoration(
            //color: Colors.red,
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[
                  Colors.red,
                  Colors.red[300],
                  Colors.red[300],
                  Colors.red,
                ]),
            boxShadow: [
              BoxShadow(
                  color: Colors.grey[100],
                  spreadRadius: 7,
                  blurRadius: 4,
                  offset: Offset(0, 3))
            ],
            borderRadius: BorderRadius.circular(40),
          ),
          child: Row(
            children: <Widget>[
              Text(
                "1500",
                style: TextStyle(
                    fontSize: 30.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              Expanded(
                child: Text(""),
              ),
              Container(
                padding: EdgeInsets.all(10.0),
                margin: EdgeInsets.only(left: 10.0, right: 10.0),
                decoration: BoxDecoration(
                  color: Colors.red[200],
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey[100],
                        spreadRadius: 1,
                        blurRadius: 1,
                        offset: Offset(0, 1))
                  ],
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Text(
                  "إضافة الى السلة",
                  style: TextStyle(color: Colors.white, fontSize: 20.0),
                ),
              ),
              Container(
                child: Icon(
                  Icons.shopping_basket,
                  color: Colors.white,
                  size: 50.0,
                ),
              )
            ],
          )),
    );
  }
}
