import 'package:flutter/material.dart';
import 'views/login_view.dart';
import 'views/main_navigation_view.dart';
import 'views/home_view.dart';
import 'views/about_view.dart';
import 'views/contact_view.dart';

void main() {
  runApp(SnapBookApp());
}

class SnapBookApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SnapBook - Photography Booking',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      home: LoginView(),
      // Named routes (Requirement 7)
      routes: {
        '/home': (context) => HomeView(),
        '/about': (context) => AboutView(),
        '/contact': (context) => ContactView(),
        '/main_navigation': (context) => MainNavigationView(),
      },
    );
  }
}
