import 'package:facebookclone/pages/friends_page.dart';
import 'package:facebookclone/pages/home_page.dart';
import 'package:facebookclone/pages/market_place_page.dart';
import 'package:facebookclone/pages/notification_page.dart';
import 'package:facebookclone/pages/profile_page.dart';
import 'package:facebookclone/pages/reels_page.dart';
import 'package:facebookclone/widgets/home/home_menu_drawer.dart';
import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;

class MainTab extends StatefulWidget {
  const MainTab({super.key});

  @override
  State<MainTab> createState() => _MainTabState();
}

class _MainTabState extends State<MainTab> with SingleTickerProviderStateMixin {
  TabController? _tabController;
  final List<Tab> topTabs = <Tab>[
    Tab(icon: Icon(Icons.home)),
    Tab(icon: Icon(Icons.ondemand_video_outlined)),
    Tab(icon: Icon(Icons.people)),
    Tab(icon: Icon(Icons.shopping_bag_outlined)),
    Tab(
      icon: badges.Badge(
        badgeContent: Text(
          '3',
          style: TextStyle(color: Colors.white, fontSize: 12),
        ),
        child: Icon(Icons.notifications),
      ),
    ),
    Tab(
      child: CircleAvatar(
        radius: 24,
        backgroundImage: NetworkImage('https://picsum.photos/200'),
      ),
    ),
  ];

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    _tabController =
        TabController(length: topTabs.length, initialIndex: 4, vsync: this)
          ..addListener(() {
            setState(() {});
          });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: HomeMenuDrawer(),
      appBar: AppBar(
        // leading: Builder(
        //   builder: (context) {
        //     return IconButton(
        //       icon: const Icon(Icons.menu),
        //       onPressed: () {
        //         Scaffold.of(context).openDrawer();
        //       },
        //     );
        //   },
        // ),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            _scaffoldKey.currentState!.openDrawer();
          },
        ),
        leadingWidth: 40,

        title: Text('Facebook', style: TextStyle(fontWeight: FontWeight.w600)),
        titleSpacing: 0,
        centerTitle: false,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[300],
              ),
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.add_box_outlined),
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[300],
              ),
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.search),
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[300],
              ),
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.message_outlined),
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
              ),
            ),
          ),
        ],
        bottom: TabBar(
          tabs: topTabs,
          controller: _tabController,
          indicatorColor: Colors.black,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          HomePage(),
          ReelsPage(),
          FriendsPage(),
          MarketPlacePage(),
          NotificationPage(),
          ProfilePage(),
        ],
      ),
    );
  }
}
