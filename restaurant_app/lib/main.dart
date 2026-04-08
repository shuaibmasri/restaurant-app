import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/Pages/Tips/getStart.dart';
import 'package:restaurant_app/Pages/Tips/tips.dart';
import 'package:restaurant_app/Pages/config.dart';
import 'package:restaurant_app/Pages/home/home.dart';
import 'package:restaurant_app/Pages/provider/cart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:splashscreen/splashscreen.dart';
import 'package:restaurant_app/Pages/provider/loading.dart';

void main()  async{
  WidgetsFlutterBinding.ensureInitialized();
  prefs = await SharedPreferences.getInstance();
  G_Cus_Id_val = prefs.getString(G_Cus_Id);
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
        create: (context) => LoadingController(),),
      ChangeNotifierProvider<Cart>(
        create: (context) => Cart(),)
    ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: new SplashScreen(
            seconds: 3,
            routeName: "/",
            navigateAfterSeconds: G_Cus_Id_val == null? new GetSrart(): new Home(),
            title: new Text(
              'مرحباً بكم في تطبيق مطعمك',
              style: new TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 20.0, color: Colors.white),
            ),
            image: new Image.network(
                'https://flutter.io/images/catalog-widget-placeholder.png'),
            backgroundColor: primaryColor,
            styleTextUnderTheLoader: new TextStyle(),
            photoSize: 100.0,
            onClick: () => print('Resturant App'),
            loaderColor: Colors.white,
          ),
        ));
  }
}
