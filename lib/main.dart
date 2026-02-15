import 'package:flutter/material.dart';
import 'package:flutter_instagram_clone_application/screens/activity_screen.dart';
import 'package:flutter_instagram_clone_application/screens/home_screen.dart';
import 'package:flutter_instagram_clone_application/screens/login_screen.dart';
import 'package:flutter_instagram_clone_application/screens/main_screen.dart';
import 'package:flutter_instagram_clone_application/screens/post_screen.dart';
import 'package:flutter_instagram_clone_application/screens/search_screen.dart';
import 'package:flutter_instagram_clone_application/screens/switch_account_screen.dart';
import 'package:flutter_instagram_clone_application/screens/user_profile_screen.dart';

void main() {
  runApp(const Application());
}

class Application extends StatelessWidget {
  const Application({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: TextTheme(
          headline1: TextStyle(
            fontFamily: 'GB',
            fontSize: 16.0,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            primary: Color(0xffF35383),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            textStyle: TextStyle(
                fontFamily: 'GB', fontSize: 16.0, fontWeight: FontWeight.w700),
          ),
        ),
      ),
      home: MainScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xff1C1F2E),
        image: DecorationImage(
          repeat: ImageRepeat.repeat,
          image: AssetImage('images/pattern1.png'),
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          alignment: AlignmentDirectional.bottomCenter,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 70.0),
              child: Center(
                child: Image.asset('images/logo_splash.png'),
              ),
            ),
            Positioned(
              bottom: 32.0,
              child: Column(
                children: [
                  Text(
                    'from',
                    style: TextStyle(color: Colors.grey),
                  ),
                  Text(
                    'ExpertFlutter',
                    style: TextStyle(color: Colors.blueAccent),
                  ),
                  
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
