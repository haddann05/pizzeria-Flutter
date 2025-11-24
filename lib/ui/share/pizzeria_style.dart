import 'package:flutter/material.dart';

class PizzeriaStyle {
  static final TextStyle baseTextStyle = TextStyle(
    fontWeight: FontWeight.bold,
  );

  static final TextStyle pageTitleTextStyle = baseTextStyle.copyWith(
    fontSize: 24.0,
  );

  static final TextStyle headerTextStyle = baseTextStyle.copyWith(
    fontSize: 20.0,
  );

  static final TextStyle regularTextStyle = baseTextStyle.copyWith(
    fontSize: 18.0,
  );

  static final TextStyle subHeaderTextStyle = baseTextStyle.copyWith(
    fontSize: 20.0,
  );

  static final TextStyle itemPriceTextStyle = TextStyle(
    color: Colors.blueGrey,
  );

  static final TextStyle subPriceTextStyle = baseTextStyle.copyWith(
    color: Colors.indigo,
    fontSize: 20.0,
  );

  static final TextStyle priceTotalTextStyle = baseTextStyle.copyWith(
    color: Colors.indigo,
    fontSize: 22.0,
  );

  static final TextStyle errorTextStyle = baseTextStyle.copyWith(
    color: Colors.red,
    fontSize: 22.0,
  );
}

