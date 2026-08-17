import 'package:flutter/material.dart';
import 'ui/beranda.dart';
// ignore: unused_import
import 'ui/login.dart';
// ignore: unused_import
import 'helpers/user_info.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Klinik APP',
      debugShowCheckedModeBanner: false,
      home: const Beranda(),
    );
  }
}
