import 'package:flutter/material.dart';
import 'package:tugas6/screens/homepage.dart';

void main() {
  runApp(MaterialApp(
    home: Homepage(),
    title: 'Animal Encyclopedia',
    debugShowCheckedModeBanner: false,
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: Colors.black,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ),
  ));
}