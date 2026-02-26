import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/screens/Home_page.dart';
import 'package:news_app/services/news_services.dart';

void main() {
  runApp(NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}
