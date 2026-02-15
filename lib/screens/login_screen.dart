import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  FocusNode negahban1 = FocusNode();
  FocusNode negahban2 = FocusNode();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    negahban1.addListener(() {
      setState(() {});
    });
    negahban2.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff323A99), Color(0xffF98BFC)],
          begin: AlignmentDirectional.topCenter,
          end: AlignmentDirectional.bottomEnd,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          alignment: AlignmentDirectional.bottomCenter,
          children: [
            _getImageContainer(),
            _getContainerBox(context),
          ],
        ),
      ),
    );
  }

  Widget _getImageContainer() {
    return Positioned(
      right: 0,
      left: 0,
      bottom: 0,
      top: 45,
      child: Column(
        children: [
          Expanded(
            child: Image.asset('images/rocket.png'),
          ),
          Expanded(child: Container()),
        ],
      ),
    );
  }

  Widget _getContainerBox(BuildContext context) {
    return Column(
      children: [
        Expanded(child: Container()),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(15.0),
                topLeft: Radius.circular(15.0),
              ),
              color: Color(0xff1C1F2E),
            ),
            child: _getContainerWidgets(context),
          ),
        ),
      ],
    );
  }

  Widget _getContainerWidgets(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
        ),
        SizedBox(
          height: 50.0,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Sign in to ',
              style: Theme.of(context).textTheme.headline1,
            ),
            Image.asset('images/mood.png'),
          ],
        ),
        SizedBox(
          height: 32.0,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 44.0),
          child: TextField(
            focusNode: negahban1,
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              labelText: 'Email',
              labelStyle: TextStyle(
                fontFamily: 'GM',
                fontSize: 16.0,
                color: negahban1.hasFocus ? Color(0xffF35383) : Colors.white,
              ),
            
              contentPadding:
                  EdgeInsets.symmetric(vertical: 15.0, horizontal: 16.0),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(15.0),
                ),
                borderSide: BorderSide(
                  color: Color(0xffC5C5C5),
                  width: 3.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(15.0),
                ),
                borderSide: BorderSide(
                  color: Color(0xffF35383),
                  width: 3.0,
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 32.0,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 44.0),
          child: TextField(
            style: TextStyle(color: Colors.white),
            focusNode: negahban2,
            decoration: InputDecoration(
              labelText: 'Password',
              labelStyle: TextStyle(
                fontFamily: 'GM',
                fontSize: 16.0,
                color: negahban2.hasFocus ? Color(0xffF35383) : Colors.white,
              ),
              contentPadding:
                  EdgeInsets.symmetric(vertical: 15.0, horizontal: 16.0),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(15.0),
                ),
                borderSide: BorderSide(
                  color: Color(0xffC5C5C5),
                  width: 3.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(15.0),
                ),
                borderSide: BorderSide(
                  color: Color(0xffF35383),
                  width: 3.0,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    negahban1.dispose();
    negahban2.dispose();
    // TODO: implement dispose
    super.dispose();
  }
}
