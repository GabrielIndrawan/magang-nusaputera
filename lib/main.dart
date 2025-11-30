import 'package:aplikasi_smk_nusaputera_1/widgets/contents/dashboard.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/provider/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://ejqntxixvspkgmdtnxiw.supabase.co", 
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVqcW50eGl4dnNwa2dtZHRueGl3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjA4NjYxMTIsImV4cCI6MjA3NjQ0MjExMn0.Gt3HSjVK1IHx51chlJCH4cX-2sylUBVE9O7bv-lhZ6g"
  );

  runApp(ChangeNotifierProvider(
      create: (_) => AppProviderNotifier(),
      child: MyApp(),
    )
  );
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
      home: MainPage(),
    );
  }
}