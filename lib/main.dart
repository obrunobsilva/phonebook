import 'package:flutter/material.dart';
import 'package:phonebook/pages/home_page.dart';

void main() {
  runApp(
    MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(hintColor: Colors.red),
    ),
  );
}
