import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'pizzeria_style.dart';

class TotalWidget extends StatelessWidget {
  final double total;

  const TotalWidget(this.total, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat("#0.00€", "fr_FR");
    final totalAffiche = formatter.format(total);

    return Container(
      padding: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        border: Border.all(color: Colors.black),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              'TOTAL',
              style: PizzeriaStyle.priceTotalTextStyle,
            ),
          ),
          Expanded(
            child: Text(
              totalAffiche,
              style: PizzeriaStyle.priceTotalTextStyle,
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}

