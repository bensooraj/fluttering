import 'package:flutter/material.dart';

class KConstants {
  static const String isDarkModeKey = 'isDarkModeKey';
}

class KTextStyle {
  static const TextStyle titleTealText = TextStyle(
    color: Colors.teal,
    fontSize: 18.0,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle descriptionText = TextStyle(fontSize: 16.0);
}

class KCardList {
  static const List<String> cardList = [
    'Basic Layout',
    'Key Concepts',
    'Clean UI',
    'Fix Bugs',
  ];
}
