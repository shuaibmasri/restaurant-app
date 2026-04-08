import 'package:flutter/material.dart';

class LoadingController with ChangeNotifier{
  void add_loading(){
    notifyListeners();
  }
}