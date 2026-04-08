import 'package:flutter/material.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'package:manager_app/Pages/provider/loading.dart';
import 'package:manager_app/Pages/users/edit.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';

late List<UsersData> userList;

//Single Users
class UsersData {
  // ignore: non_constant_identifier_names
  String user_id;
  // ignore: non_constant_identifier_names
  String user_name;
  // ignore: non_constant_identifier_names
  String user_pwd;
  // ignore: non_constant_identifier_names
  String user_mobile;
  // ignore: non_constant_identifier_names
  bool user_active;
  // ignore: non_constant_identifier_names
  String user_lastdate;
  // ignore: non_constant_identifier_names
  String user_note;

  UsersData({
    // ignore: non_constant_identifier_names
    required this.user_id,
    // ignore: non_constant_identifier_names
    required this.user_name,
    // ignore: non_constant_identifier_names
    required this.user_pwd,
    // ignore: non_constant_identifier_names
    required this.user_active,
    // ignore: non_constant_identifier_names
    required this.user_lastdate,
    // ignore: non_constant_identifier_names
    required this.user_mobile,
    // ignore: non_constant_identifier_names
    required this.user_note});
}
// ignore: must_be_immutable
class SingleUser extends StatelessWidget {
  // ignore: non_constant_identifier_names
  int user_index;
  UsersData users;
  SingleUser(
      {
        // ignore: non_constant_identifier_names
        required this.user_index,
        required this.users
      });
  @override
  Widget build(BuildContext context) {
    var myprovider = Provider.of<LoadingController>(context);
    return Card(
      child: Column(
        children: <Widget>[
          GestureDetector(
            onTap: (){
              userList.removeAt(user_index);
              deleteData("user_id",users.user_id,"users/delete_user.php");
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
              title: Text(
                users.user_name,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(users.user_mobile),
                  Text(users.user_lastdate)
                ],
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
                                builder: (context) => EditUser(
                                  user_index: user_index,
                                  users: users,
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