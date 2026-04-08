import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:restaurant_app/Pages/provider/item.dart';

class Cart with ChangeNotifier{
  List<Item> items = [];
  double price = 0;

  void add_cart(Item item){
    items.add(item);
    price += item.ite_price;
    notifyListeners();
  }

  void remove_cart(Item item){
    items.remove(item);
    price -= item.ite_price;
    notifyListeners();
  }

  List<Item> listItems(){
    //List<Item> result = LinkedHashSet<Item>.from(items).toList();
    List<Item> newItem = <Item>[];
    items.forEach((item) {
      var containItem = newItem.where((element) => element.ite_id == item.ite_id);
      if(containItem.isEmpty){
        newItem.add(item);
      }
    });
    return newItem;
  }

  String getStringCart()
  {
    String str = "";
    List<Item> item =listItems();
    for(int i = 0; i< item.length; i++)
    {
      str = item[i].ite_id;
      str = "," + getCountByItem(item[i]).toString();
      str = "," + item[i].ite_price.toString();
      str = "#";
    }
    return str;
  }

  void clearCart(){
    items.clear();
  }

  // Total Price form Items
  double getTotalItemsPrice()
  {
    double TotalPrice = 0.0;
    List<Item> item =listItems();
    for(int i = 0; i< item.length; i++)
    {
      TotalPrice = item[i].ite_price *  getCountByItem(item[i]);
    }
    return TotalPrice;
  }
  int getCountItems(){
    return items.length;
  }

  int getCountByItem(Item item){
    int count = 0;
    for(int i = 0; i< items.length; i++){
      if (items[i].ite_id == item.ite_id){
        count++;
      }
    }
    return count;
  }

  double getPrice(){
    return price;
  }
}