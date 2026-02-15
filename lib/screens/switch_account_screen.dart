import 'dart:ui';
import 'package:flutter/material.dart';

class SwitchAccountPage extends StatelessWidget {
  const SwitchAccountPage({Key? key}) : super(key: key);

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
        body: Column(
          children: [
            Expanded(
              child: Stack(
                alignment: AlignmentDirectional.bottomCenter,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image:
                            AssetImage('images/switch_account_background.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 44.0,
                    child: ClipRRect(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 7.0, sigmaY: 7.0),
                        child: Container(
                          width: 340.0,
                          height: 352.0,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.0),
                            gradient: LinearGradient(
                                colors: [
                                  Color.fromRGBO(255, 255, 255, 0.5),
                                  Color.fromRGBO(255, 255, 255, 0.2),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight),
                          ),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 32.0,
                              ),
                              Image.asset('images/profile.png'),
                              SizedBox(
                                height: 20.0,
                              ),
                              Text(
                                'Amirahmad Adibi',
                                style: Theme.of(context).textTheme.headline1,
                              ),
                              SizedBox(
                                height: 20.0,
                              ),
                              SizedBox(
                                width: 129.0,
                                height: 46.0,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  child: Text('Confirm'),
                                  style:
                                      Theme.of(context).elevatedButtonTheme.style,
                                ),
                              ),
                              SizedBox(
                                height: 32.0,
                              ),
                              Text(
                                'switch account',
                                style: Theme.of(context).textTheme.headline1,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 132.0, bottom: 63.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                'Don\'t have a account? /',
                style: TextStyle(color: Colors.grey[600], fontSize: 16.0,fontFamily: 'GB'),
              ),
              Text(
                ' Sign Up',
                style: TextStyle(color: Colors.white, fontSize: 16.0,fontFamily: 'GB' , fontWeight: FontWeight.w700),
                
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
