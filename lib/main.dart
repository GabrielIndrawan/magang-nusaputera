import 'package:aplikasi_smk_nusaputera_1/dashboard.dart';
import 'package:aplikasi_smk_nusaputera_1/about_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: "sans-serif",
      ),
      debugShowCheckedModeBanner: false,
      routes: {
        "dashboard": (context) => DashboardPage(),
        "about": (context) => DescriptionPage(),
      },
      home: DashboardPage(),
    );
  }
}