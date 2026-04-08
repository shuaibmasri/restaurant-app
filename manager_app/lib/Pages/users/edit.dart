import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:manager_app/Pages/component/progress.dart';
import 'package:manager_app/Pages/config.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'package:manager_app/Pages/provider/loading.dart';
import 'package:manager_app/Pages/users/user_data.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:toast/toast.dart';

// ignore: must_be_immutable
class EditUser extends StatefulWidget {
  // ignore: non_constant_identifier_names
  int user_index;
  UsersData users;

  // ignore: non_constant_identifier_names
  EditUser( {required this.user_index, required this.users});
  @override
  _EditUserState createState() => _EditUserState();
}

class _EditUserState extends State<EditUser> {
  bool isLoading = false;
  // ignore: non_constant_identifier_names
  bool CheckActive = false;
  var _formKey = GlobalKey<FormState>();
  TextEditingController txtUserName = new TextEditingController();
  TextEditingController txtUserpwd = new TextEditingController();
  TextEditingController txtUserMobile = new TextEditingController();
  TextEditingController txtUserNotes = new TextEditingController();
  void updateData(context, LoadingController load) async {
    if (!await checkInternetConn()) {
      Toast.show("There is not Internt Connection", context,
          duration: Toast.LENGTH_SHORT, gravity: Toast.BOTTOM);
    }
    //bool chickValid = _formKey.currentState.validate();
    load.add_loading();
    if (txtUserName.text.isNotEmpty &&
        txtUserpwd.text.isNotEmpty &&
        txtUserMobile.text.isNotEmpty ) {
      isLoading = true;
      load.add_loading();
      Map arr = {
        "user_id":widget.users.user_id,
        "user_name":txtUserName.text,
        "user_mobile":txtUserMobile.text,
        "user_pwd":txtUserpwd.text,
        "user_active":CheckActive? "1":"0",
        "user_note":txtUserNotes.text,
      };
      bool resulst = await SaveData(arr,"users/update_user.php", context, null, "Update");
      userList[widget.user_index].user_name = txtUserName.text;
      userList[widget.user_index].user_mobile = txtUserMobile.text;
      userList[widget.user_index].user_pwd = txtUserpwd.text;
      userList[widget.user_index].user_note = txtUserNotes.text;
      userList[widget.user_index].user_active = CheckActive;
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
    txtUserName.dispose();
    txtUserMobile.dispose();
    txtUserpwd.dispose();
    txtUserNotes.dispose();
  }
  void initState() {
    // TODO: implement initState
    super.initState();
    txtUserName.text = widget.users.user_name;
    txtUserMobile.text = widget.users.user_mobile;
    txtUserpwd.text = widget.users.user_pwd;
    txtUserNotes.text = widget.users.user_note;
    // ignore: unrelated_type_equality_checks
    if(widget.users.user_active == "1"){
      CheckActive = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text("إضافة مستخدم جديد"),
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
                              controller: txtUserName,
                              decoration: InputDecoration(
                                hintText: "اسم المستخدم",
                                border: InputBorder.none,
                              ),
                              validator: (String? value) {
                                if (value!.isEmpty || value.length < 1) {
                                  return 'يجب إدخال اسم المستخدم';
                                }
                              },
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(bottom: 30.0),
                            padding: EdgeInsets.only(right: 20.0, left: 20.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25.0),
                            ),
                            child: TextFormField(
                              controller: txtUserMobile,
                              decoration: InputDecoration(
                                hintText: "رقم الموبايل",
                                border: InputBorder.none,
                              ),
                              validator: (String? value) {
                                if (value!.isEmpty ||
                                    value.length < 1 ||
                                    value.indexOf('.') == -1 ||
                                    value.indexOf('@') == -1) {
                                  return 'يجب إدخال رقم الموبايل';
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
                                    controller: txtUserpwd,
                                    obscureText: true,
                                    decoration: InputDecoration(
                                      hintText: "كلمة المرور",
                                      border: InputBorder.none,
                                    ),
                                    validator: (String? value) {
                                      if (value!.isEmpty || value.length < 6) {
                                        return 'يجب إدخال كلمة المرور';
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
                            child: TextFormField(
                              controller: txtUserNotes,
                              maxLines: null,
                              keyboardType: TextInputType.multiline,
                              decoration: InputDecoration(
                                hintText: "ملاحظات",
                                border: InputBorder.none,
                              ),
                              validator: (String? value) {
                                if (value!.isEmpty ||
                                    value.length < 1 ||
                                    value.indexOf('.') == -1 ||
                                    value.indexOf('@') == -1) {
                                  return 'يحب إدخال ملاحظات';
                                }
                              },
                            ),
                          ),
                          Container(
                              margin: EdgeInsets.only(bottom: 10.0),
                              padding: EdgeInsets.only(right: 20.0, left: 20.0),
                              child: Checkbox(
                                value: CheckActive,
                                onChanged: (newValue) {
                                  setState(() {
                                    CheckActive = newValue!;
                                  });
                                },
                              )),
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
