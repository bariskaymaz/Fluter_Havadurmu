import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:hava_durumu_app/dio.dart';
import 'package:hava_durumu_app/gridview_cesitleri.dart';
import 'package:hava_durumu_app/json_api_future.dart';
import 'package:hava_durumu_app/listview_kullanimi.dart';
import 'package:hava_durumu_app/car_lisstede.dart'; // bunları el ile eklemeye devam et

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorObservers: [FlutterSmartDialog.observer],
      // here
      builder: FlutterSmartDialog.init(),
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(title: const Text('Liste ve veri islemeleri')),
        body: Diokullanimi(),
      ),
    );
  }
}
