import 'package:flutter/material.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1C1F2E),
      body: SafeArea(
        child: Stack(
          alignment: AlignmentDirectional.bottomCenter,
          children: [
            CustomScrollView(slivers: [
              SliverToBoxAdapter(
                child: _getFirstRow(),
              ),
              SliverToBoxAdapter(
                child: _getContainer(),
              ),
              SliverPadding(
                padding: EdgeInsets.only(top: 10, left: 17, right: 17),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    ((context, index) {
                      return Container(
                        width: 128,
                        height: 128,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10.0),
                          child: Image.asset(
                            'images/item$index.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    }),
                    childCount: 9,
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(vertical: 47.0,),
              ),
            ]),
            Container(
              width: 428.0,
              height: 83.0,
              decoration: BoxDecoration(
                color: Color(0xff272B40),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(17),
                  topLeft: Radius.circular(17),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(right: 17.0, left: 17.0,top: 10.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'draft',
                      style: TextStyle(
                        fontFamily: 'GB',
                        color: Color(0xffF35383),
                        fontSize: 16.0,
                      ),
                    ),
                    Text(
                      'Gallery',
                      style: TextStyle(
                        fontFamily: 'GB',
                        color: Colors.white,
                        fontSize: 16.0,
                      ),
                    ),
                    Text(
                      'Take',
                      style: TextStyle(
                        fontFamily: 'GB',
                        color: Colors.white,
                        fontSize: 16.0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getFirstRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 17.0, vertical: 30.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            child: Row(
              children: [
                Text(
                  'Post',
                  style: TextStyle(
                    fontFamily: 'GB',
                    color: Colors.white,
                    fontSize: 16.0,
                  ),
                ),
                SizedBox(
                  width: 15.0,
                ),
                Image.asset('images/icon_arrow_down.png')
              ],
            ),
          ),
          Container(
            child: Row(
              children: [
                Text(
                  'Next',
                  style: TextStyle(
                    fontFamily: 'GB',
                    color: Colors.white,
                    fontSize: 16.0,
                  ),
                ),
                SizedBox(
                  width: 15.0,
                ),
                Image.asset('images/icon_arrow_right_box.png'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _getContainer() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 17.0),
      width: 360.0,
      height: 375.0,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: FittedBox(
          fit: BoxFit.cover,
          child: Image.asset('images/item9.png'),
        ),
      ),
    );
  }
}
