import 'package:facebookclone/pages/home_page.dart';
import 'package:facebookclone/widgets/main_tab.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Facebbok",
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: MainTab()),
    );
  }
}
