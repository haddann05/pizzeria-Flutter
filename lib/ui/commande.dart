import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/cart.dart';
import 'share/appbar_widget.dart';
import 'share/bottom_navigation_bar_widget.dart';
import 'share/pizzeria_style.dart';

// Page de validation de commande
class Commande extends StatefulWidget {
  const Commande({Key? key}) : super(key: key);

  @override
  State<Commande> createState() => _CommandeState();
}

class _CommandeState extends State<Commande> {
  int _livraison = 0; // 0 = Sur place, 1 = À emporter, 2 = À domicile
  int _paiement = 0; // 0 = Carte de crédit, 1 = PayPal, 2 = Sur place

  @override
  Widget build(BuildContext context) {
    final format = NumberFormat("###.00 €");
    final cart = Provider.of<Cart>(context);

    return Scaffold(
      appBar: AppBarWidget('Commande'),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: <Widget>[
          // Section Livraison
          Text(
            'Livraison',
            style: PizzeriaStyle.headerTextStyle,
          ),
          RadioListTile<int>(
            title: Text('Sur place'),
            value: 0,
            groupValue: _livraison,
            secondary: Icon(Icons.restaurant),
            onChanged: (value) {
              setState(() {
                _livraison = value!;
              });
            },
          ),
          RadioListTile<int>(
            title: Text('À emporter'),
            value: 1,
            groupValue: _livraison,
            secondary: Icon(Icons.shopping_bag),
            onChanged: (value) {
              setState(() {
                _livraison = value!;
              });
            },
          ),
          RadioListTile<int>(
            title: Text('À domicile'),
            value: 2,
            groupValue: _livraison,
            secondary: Icon(Icons.home),
            onChanged: (value) {
              setState(() {
                _livraison = value!;
              });
            },
          ),
          SizedBox(height: 24),
          // Section Moyen de paiement
          Text(
            'Moyen de paiement',
            style: PizzeriaStyle.headerTextStyle,
          ),
          RadioListTile<int>(
            title: Text('Carte de crédit'),
            value: 0,
            groupValue: _paiement,
            secondary: Icon(Icons.credit_card),
            onChanged: (value) {
              setState(() {
                _paiement = value!;
              });
            },
          ),
          RadioListTile<int>(
            title: Text('PayPal'),
            value: 1,
            groupValue: _paiement,
            secondary: Icon(Icons.payment),
            onChanged: (value) {
              setState(() {
                _paiement = value!;
              });
            },
          ),
          RadioListTile<int>(
            title: Text('Sur place'),
            value: 2,
            groupValue: _paiement,
            secondary: Icon(Icons.euro),
            onChanged: (value) {
              setState(() {
                _paiement = value!;
              });
            },
          ),
          SizedBox(height: 24),
          // Récapitulatif des prix
          Container(
            padding: EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              border: Border.all(color: Colors.black),
            ),
            child: Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text('TOTAL HT', style: PizzeriaStyle.priceTotalTextStyle),
                    Text(
                      format.format(cart.getTotalHT()),
                      style: PizzeriaStyle.priceTotalTextStyle,
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text('TVA', style: PizzeriaStyle.priceTotalTextStyle),
                    Text(
                      format.format(cart.getTVA()),
                      style: PizzeriaStyle.priceTotalTextStyle,
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text('TOTAL TTC', style: PizzeriaStyle.priceTotalTextStyle),
                    Text(
                      format.format(cart.getTotalTTC()),
                      style: PizzeriaStyle.priceTotalTextStyle,
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          // Bouton finaliser la commande
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade800,
              minimumSize: Size(double.infinity, 50),
            ),
            onPressed: () {
              // TODO: Implémenter la finalisation de la commande
              print('Commande validée');
            },
            child: Text(
              'COMMANDER',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBarWidget(1),
    );
  }
}

