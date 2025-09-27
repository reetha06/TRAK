import 'package:flutter/material.dart';
import 'package:trak/initial_page.dart';

void main() {
  runApp(const TrakApp());
}

class TrakApp extends StatelessWidget {
  const TrakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TRAK',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter',
      ),
      // The initial page of the app, which you have already defined.
      home: const InitialPage(),
    );
  }
}
