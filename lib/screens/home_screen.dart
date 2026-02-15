import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_instagram_clone_application/screens/share_bottomsheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1C1F2E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        title: Container(
          width: 128.0,
          height: 24.0,
          child: Image.asset('images/moodinger_logo.png'),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                  backgroundColor: Colors.transparent,
                  barrierColor: Colors.transparent,
                  context: context,
                  isScrollControlled: true,
                  builder: (BuildContext context) {
                    return Padding(
                      padding: EdgeInsets.only(
                          bottom: MediaQuery.of(context).viewInsets.bottom),
                      child: DraggableScrollableSheet(
                          initialChildSize: 0.4,
                          minChildSize: 0.2,
                          maxChildSize: 0.7,
                          builder: (context, scrollController) {
                            return ShareBottomSheet(
                              bottomSheetController: scrollController,
                            );
                          }),
                    );
                  });
            },
            child: Container(
              margin: EdgeInsets.only(right: 17.0),
              height: 24.0,
              width: 24.0,
              child: Image.asset('images/icon_direct.png'),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            
            SliverToBoxAdapter(
              child: _getStoryList(),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                ((context, index) {
                  return _getHeaderPostAndContent();
                }),
                childCount: 4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getPostList() {
    return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: 10,
        itemBuilder: (context, index) {
          return _getHeaderPostAndContent();
        });
  }

  Widget _getHeaderPostAndContent() {
    return Column(
      children: [
        SizedBox(
          height: 34.0,
        ),
        Padding(
          padding: const EdgeInsets.only(right: 18.0),
          child: Row(
            children: [
              _getStoryBox(),
              Padding(
                padding: const EdgeInsets.only(left: 12.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AmirahmadAdibi',
                      style: TextStyle(
                          fontFamily: 'GB',
                          color: Colors.white,
                          fontSize: 12.0),
                    ),
                    Text(
                      'امیراحمد برنامه‌نویس موبایل',
                      style: TextStyle(
                          fontFamily: 'SM',
                          color: Colors.white,
                          fontSize: 12.0),
                    ),
                  ],
                ),
              ),
              Spacer(),
              Image.asset('images/icon_menu.png'),
            ],
          ),
        ),
        SizedBox(
          height: 23.0,
        ),
        Container(
          height: 420.0,
          width: 394.0,
          child: Stack(
            alignment: AlignmentDirectional.topCenter,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15.0),
                child: Image.asset('images/post_cover.png'),
              ),
              Positioned(
                top: 15,
                right: 15,
                child: Image.asset('images/icon_video.png'),
              ),
              Positioned(
                bottom: 0,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15.0),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                    child: Container(
                      width: 340.0,
                      height: 46.0,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color.fromRGBO(255, 255, 255, 0.5),
                            Color.fromRGBO(255, 255, 255, 0.2),
                          ],
                          begin: AlignmentDirectional.centerStart,
                          end: AlignmentDirectional.centerEnd,
                        ),
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Row(
                            children: [
                              Image.asset('images/icon_hart.png'),
                              SizedBox(
                                width: 6.0,
                              ),
                              Text(
                                '2.6 K',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Image.asset('images/icon_comments.png'),
                              SizedBox(
                                width: 6.0,
                              ),
                              Text(
                                '1.8 K',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          Image.asset('images/icon_share.png'),
                          Image.asset('images/icon_save.png'),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _getStoryBox() {
    return Padding(
      padding: const EdgeInsets.only(left: 17.0),
      child: DottedBorder(
        color: Color(0xffF35383),
        borderType: BorderType.RRect,
        radius: Radius.circular(17),
        padding: EdgeInsets.all(4),
        strokeWidth: 2.0,
        dashPattern: [40.0, 10],
        child: ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          child: Container(
            height: 38,
            width: 38,
            child: Image.asset('images/profile.png'),
          ),
        ),
      ),
    );
  }

  Widget _getStoryListBox() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
      child: Column(
        children: [
          DottedBorder(
            color: Color(0xffF35383),
            borderType: BorderType.RRect,
            radius: Radius.circular(17),
            padding: EdgeInsets.all(4),
            strokeWidth: 2.0,
            dashPattern: [40.0, 10],
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(15)),
              child: Container(
                height: 58,
                width: 58,
                child: Image.asset('images/profile.png'),
              ),
            ),
          ),
          SizedBox(
            height: 10.0,
          ),
          Text(
            'test',
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _getAddStoryBox() {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(17.0),
            ),
            border: Border.all(width: 2.0, color: Colors.white),
          ),
          child: Center(
            child: Image.asset('images/icon_plus.png'),
          ),
        ),
        Text(
          'Your Story',
          style: TextStyle(color: Colors.white),
        ),
      ],
    );
  }

  Widget _getStoryList() {
    return Container(
      height: 120,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return index == 0 ? _getAddStoryBox() : _getStoryListBox();
          }),
    );
  }
}

// ElevatedButton(
//                 onPressed: () {
//                   showModalBottomSheet(
//                       backgroundColor: Colors.transparent,
//                       barrierColor: Colors.transparent,
//                       context: context,
//                       isScrollControlled: true,
//                       builder: (BuildContext context) {
//                         return DraggableScrollableSheet(
//                             initialChildSize: 0.4,
//                             minChildSize: 0.2,
//                             maxChildSize: 0.7,
//                             builder: (context, scrollController) {
//                               return ShareBottomSheet(
//                                 bottomSheetController: scrollController,
//                               );
//                             });
//                       });
//                 },
//                 child: Text('Open BottomShit'),
//               ),
//               Container(
//                 height: 120,
//                 child: ListView.builder(
//                     scrollDirection: Axis.horizontal,
//                     itemBuilder: (context, index) {
//                       return index == 0
//                           ? _getAddStoryBox()
//                           : _getStoryListBox();
//                     }),
//               ),
//               _getPostList(),
