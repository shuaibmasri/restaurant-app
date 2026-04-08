import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:manager_app/Pages/component/progress.dart';
import 'package:manager_app/Pages/config.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'package:manager_app/Pages/provider/loading.dart';
import 'package:manager_app/Pages/users/add.dart';
import 'package:manager_app/Pages/users/user_data.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';



class Users extends StatefulWidget {
  @override
  _UsersState createState() => _UsersState();
}

class _UsersState extends State<Users> {
  late ScrollController myScroll;
  late GlobalKey<RefreshIndicatorState> refreshKey;
  bool loadingList = false;
  int i = 0;
  void getUsersData(int count,String strSearch ) async {
    loadingList = true;
   setState(() {});
    List? arr = await getData(count,"users/readusers.php",strSearch,"");
    for (int i = 0; i < arr!.length; i++) {
      userList.add(new UsersData(
        user_id: arr[i]["user_id"],
        user_name: arr[i]["user_name"],
        user_pwd: arr[i]["user_pwd"],
        user_mobile: arr[i]["user_mobile"],
        user_active: arr[i]["user_active"] == "1"? true: false,
        user_lastdate: arr[i]["user_lastdate"],
        user_note: arr[i]["user_notes"],
      ));
    }
    loadingList = false;
    setState(() {});
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    myScroll.dispose();
    userList.clear();
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //userList = new List<UsersData>();
    myScroll = new ScrollController();
    refreshKey = GlobalKey<RefreshIndicatorState>();
    getUsersData(0,"");

    myScroll.addListener(() {
      if (myScroll.position.pixels == myScroll.position.maxScrollExtent) {
        i += 10;
        getUsersData(i,"");
        print("Scroll");
      }
    });
  }

  Icon _searchIcon = new Icon(Icons.search);
  Widget _appBarTitle = new Text("إدارة المستخدم");

  void _searchPressed(LoadingController myProv){
    if(_searchIcon.icon == Icons.search){
      this._searchIcon = new Icon(Icons.close);
      this._appBarTitle = new TextField(
        style: TextStyle(color: Colors.white),
        decoration: new InputDecoration(
          prefixIcon: Icon(Icons.search),
          hintText: "ابحث..."
        ),
        onChanged: (text){
          print(text);
          i= 0;
          userList.clear();
          getUsersData(0,text);
          myProv.add_loading();
        },
      );
    }
    else{
      this._searchIcon = new Icon(Icons.search);
      this._appBarTitle = new Text("البحث باسم المستخدم");
    }
    myProv.add_loading();
  }
  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<LoadingController>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title:_appBarTitle,
        centerTitle: true,
        actions: [
          Container(
            padding: EdgeInsets.all(10.0),
            child: GestureDetector(
              onTap: (){
                _searchPressed(myProvider);
              },
              child: _searchIcon,
            ),
          )
        ],
      ),

      backgroundColor: Colors.grey[50],
      body: RefreshIndicator(
        onRefresh: () async {
          i = 0;
          userList.clear();
          getUsersData(0,"");
        },
        key: refreshKey,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Stack(
            children: [
              Container(
                margin: EdgeInsets.only(top: 0.0),
                child: ListView.builder(
                    itemCount: userList.length,
                    itemBuilder: (BuildContext context, int index) {
                      final item = userList[index];
                      return Dismissible(
                        key: Key(item.user_id),
                        direction: DismissDirection.startToEnd,
                        child: SingleUser(
                          user_index: index,
                          users: userList[index],
                        ),
                        onDismissed: (direction){

                            userList.remove(item);
                            deleteData("user_id",item.user_id,"users/delete_user.php");
                            myProvider.add_loading();
                        },
                      );
                    }),
              ),
              Positioned(
                child: loadingList ? circularProgress() : new Text(""),
                bottom: 0,
                left: MediaQuery.of(context).size.width / 2,
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 50.0,
        child: Column(
          children: <Widget>[
            Container(
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => AddUser()));
                },
                child: Text(
                  "إضافة مستخدم جديد",
                  style: TextStyle(color: Colors.white, fontSize: 24.0),
                ),
              ),
              padding: EdgeInsets.only(left: 50.0, right: 30.0),
              margin: EdgeInsets.only(bottom: 3.0, left: 3.0, right: 3.0),
              height: 40.0,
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

