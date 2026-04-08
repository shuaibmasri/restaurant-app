import 'package:flutter/material.dart';
import 'package:manager_app/Pages/User/login.dart';
import 'package:manager_app/Pages/config.dart';
import 'package:manager_app/Pages/home/home.dart';
import 'package:manager_app/Pages/provider/loading.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:splashscreen/splashscreen.dart';

void main()  async{
  WidgetsFlutterBinding.ensureInitialized();
  prefs = await SharedPreferences.getInstance();
  G_User_Id_val = prefs.getString(G_User_Id);
  runApp(Splash());
}

class Splash extends StatefulWidget {
  @override
  _SplashState createState() => new _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider<LoadingController>(
          create: (context) => LoadingController(),)
    ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: new SplashScreen(
        seconds: 3,
        routeName: "/",
        navigateAfterSeconds: G_User_Id_val == null? new Login(): new Home(),
        title: new Text(
          'مرحباً بكم في تطبيق إدارة مطعمك',
          style: new TextStyle(
              fontWeight: FontWeight.bold, fontSize: 20.0, color: Colors.white),
        ),
        image: new Image.asset(
            'assets/images/restaurant/012-restaurant-3.png'),
        backgroundColor: primaryColor,
        styleTextUnderTheLoader: new TextStyle(),
        photoSize: 100.0,
        onClick: () => print('Resturant App'),
        loaderColor: Colors.white,
    ),
      ));
  }
}
