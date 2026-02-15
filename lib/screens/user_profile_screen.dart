import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1C1F2E),
      body: Center(
        child: DefaultTabController(
          length: 2,
          child: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                SliverAppBar(
                  // pinned: true,
                  toolbarHeight: 80,
                  actions: [
                    Padding(
                      padding: EdgeInsets.only(right: 17, top: 18),
                      child: Icon(Icons.menu),
                    ),
                  ],
                  bottom: PreferredSize(
                    preferredSize: Size.fromHeight(10),
                    child: Container(
                      height: 14,
                      decoration: BoxDecoration(
                        color: Color(0xff1C1F2E),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                        ),
                      ),
                    ),
                  ),
                  backgroundColor: Color(0xff1C1F2E),
                  expandedHeight: 173,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Image.asset(
                      'images/item1.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: _getProfileHeader(),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 17.0, top: 10),
                    child: Row(
                      children: [
                        Image.asset('images/bio_info.png'),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 17.0, top: 10),
                    child: Row(
                      children: [
                        Image.asset('images/icon_link.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          'yek.link/Amirahmad',
                          style: TextStyle(
                            fontFamily: 'GB',
                            fontSize: 12.0,
                            color: Color(0xff55B9F7),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 17.0, top: 10),
                    child: Row(
                      children: [
                        Image.asset('images/icon_job.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          'developer',
                          style: TextStyle(
                            fontFamily: 'GB',
                            fontSize: 12.0,
                            color: Color(0xffC5C5C5),
                          ),
                        ),
                        SizedBox(
                          width: 15,
                        ),
                        Image.asset('images/icon_location.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          'IRAN',
                          style: TextStyle(
                            fontFamily: 'GB',
                            fontSize: 12.0,
                            color: Color(0xffC5C5C5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 17.0, top: 10),
                    child: Row(
                      children: [
                        Text(
                          '32',
                          style: TextStyle(
                            fontFamily: 'GB',
                            fontSize: 14.0,
                            color: Color.fromARGB(255, 255, 255, 255),
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          'Post',
                          style: TextStyle(
                            fontFamily: 'GB',
                            fontSize: 10.0,
                            color: Color(0xffC5C5C5),
                          ),
                        ),
                        SizedBox(
                          width: 15,
                        ),
                        Text(
                          '1.8K',
                          style: TextStyle(
                            fontFamily: 'GB',
                            fontSize: 14.0,
                            color: Color.fromARGB(255, 255, 255, 255),
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          'Followers',
                          style: TextStyle(
                            fontFamily: 'GB',
                            fontSize: 10.0,
                            color: Color(0xffC5C5C5),
                          ),
                        ),
                        SizedBox(
                          width: 15,
                        ),
                        Text(
                          '150',
                          style: TextStyle(
                            fontFamily: 'GB',
                            fontSize: 14.0,
                            color: Color.fromARGB(255, 255, 255, 255),
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          'Following',
                          style: TextStyle(
                            fontFamily: 'GB',
                            fontSize: 10.0,
                            color: Color(0xffC5C5C5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 17.0, top: 10),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 187.0,
                          height: 46,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15.0),
                              ),
                              textStyle: TextStyle(
                                  fontFamily: 'GB',
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w700),
                            ),
                            onPressed: () {},
                            child: Text('Follow'),
                          ),
                        ),
                        SizedBox(
                          width: 20.0,
                        ),
                        SizedBox(
                          width: 187.0,
                          height: 46,
                          child: OutlinedButton(
                            onPressed: () {},
                            child: Text(
                              'Message',
                              style: TextStyle(
                                fontFamily: 'GB',
                                fontSize: 12.0,
                                color: Color(0xffC5C5C5),
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15.0),
                              ),
                              side: BorderSide(
                                color: Color(0xffC5C5C5),
                                width: 2.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPersistentHeader(
                  delegate: TabBarViewDelegate(
                    TabBar(
                      indicatorColor: Color(0xffF35383),
                      indicatorPadding: EdgeInsets.symmetric(horizontal: 25.0),
                      indicatorWeight: 3,
                      tabs: [
                        Tab(
                          icon: Image.asset('images/icon_tab_posts.png'),
                        ),
                        Tab(
                          icon: Image.asset('images/icon_tab_bookmark.png'),
                        ),
                      ],
                    ),
                  ),
                  pinned: true,
                  floating: true,
                ),
              ];
            },
            body: TabBarView(children: [
              CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 17.0, vertical: 20),
                    sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate(
                        childCount: 10,
                        (context, index) {
                          return Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10.0),
                              child: FittedBox(
                                fit: BoxFit.cover,
                                child: Image.asset('images/item$index.png'),
                              ),
                            ),
                          );
                        },
                      ),
                      gridDelegate: SliverQuiltedGridDelegate(
                        crossAxisCount: 3,
                        pattern: [
                          QuiltedGridTile(1, 1),
                          QuiltedGridTile(2, 2),
                          QuiltedGridTile(1, 1),
                        ],
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                        repeatPattern: QuiltedGridRepeatPattern.inverted,
                      ),
                    ),
                  ),
                ],
              ),
              CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 17.0, vertical: 20),
                    sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate(
                        childCount: 10,
                        (context, index) {
                          return Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10.0),
                              child: FittedBox(
                                fit: BoxFit.cover,
                                child: Image.asset('images/item$index.png'),
                              ),
                            ),
                          );
                        },
                      ),
                      gridDelegate: SliverQuiltedGridDelegate(
                        crossAxisCount: 3,
                        pattern: [
                          QuiltedGridTile(1, 1),
                          QuiltedGridTile(2, 2),
                          QuiltedGridTile(1, 1),
                        ],
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                        repeatPattern: QuiltedGridRepeatPattern.inverted,
                      ),
                    ),
                  ),
                ],
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _getProfileHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 17.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              border: Border.all(
                width: 2,
                color: Color(0xffF35383),
              ),
              borderRadius: BorderRadius.all(
                Radius.circular(17),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(2.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: Image.asset('images/profile.png'),
              ),
            ),
          ),
          SizedBox(
            width: 15,
          ),
          Container(
            height: 70,
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'امیراحمد برنامه‌نویس موبایل',
                    style: TextStyle(
                      fontFamily: 'SM',
                      color: Colors.white,
                      fontSize: 12.0,
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    'amirahmadadibii',
                    style: TextStyle(
                      fontFamily: 'GB',
                      color: Color(0xffC5C5C5),
                      fontSize: 12.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Spacer(),
          Image.asset('images/icon_profile_edit.png'),
        ],
      ),
    );
  }
}

class TabBarViewDelegate extends SliverPersistentHeaderDelegate {
  TabBarViewDelegate(this._tabBar);

  final TabBar _tabBar;
  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    // TODO: implement build
    return Container(
      child: _tabBar,
      color: Color(0xff1C1F2E),
    );
  }

  @override
  // TODO: implement maxExtent
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  // TODO: implement minExtent
  double get minExtent => _tabBar.preferredSize.height;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    // TODO: implement shouldRebuild
    return false;
  }
}
