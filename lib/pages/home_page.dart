import 'package:facebookclone/widgets/home/home_menu_bar.dart';
import 'package:facebookclone/widgets/home/postbar.dart';
import 'package:facebookclone/widgets/home/posts.dart';
import 'package:facebookclone/widgets/home/storybar.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 8.0),
      child: ListView(
        children: [
          Postbar(),
          Divider(thickness: 1, color: Colors.black12),
          HomeMenuBar(),
          Divider(thickness: 1, color: Colors.black12),
          Storybar(),
          Divider(thickness: 1, color: Colors.black12),
          Posts()
        ],
      ),
    );
  }
}
