import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:wallaper_app/utils/utils.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {
    Utils.showStatusBarIconWhite();
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text("Hllo"),
      ),
    );
  }
}
