import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/boisson.dart';
import '../models/cart.dart';
import 'share/appbar_widget.dart';
import 'share/bottom_navigation_bar_widget.dart';
import 'share/pizzeria_style.dart';

// Page de détails d'une boisson avec personnalisation
class BoissonDetails extends StatefulWidget {
  final Boisson boisson;

  BoissonDetails(this.boisson, {Key? key}) : super(key: key);

  @override
  State<BoissonDetails> createState() => _BoissonDetailsState();
}

class _BoissonDetailsState extends State<BoissonDetails> {
  @override
  Widget build(BuildContext context) {
    final format = NumberFormat("##.00 €");
    final cart = Provider.of<Cart>(context, listen: false);

    return Scaffold(
      appBar: AppBarWidget(widget.boisson.title),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: <Widget>[
          // Image de la boisson
          Center(
            child: Image.network(
              widget.boisson.image,
              width: 150,
              height: 200,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 150,
                  height: 200,
                  color: Colors.grey[300],
                  child: Icon(Icons.local_drink, size: 80),
                );
              },
            ),
          ),
          SizedBox(height: 16),
          // Nom de la boisson
          Text(
            widget.boisson.title,
            style: PizzeriaStyle.pageTitleTextStyle,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24),
          // Slider pour la teneur en sucre (non modifiable)
          Text(
            'Teneur en sucre',
            style: PizzeriaStyle.headerTextStyle,
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: widget.boisson.sliderColor,
              inactiveTrackColor: widget.boisson.sliderColor.withOpacity(0.3),
              thumbColor: widget.boisson.sliderColor,
              overlayColor: widget.boisson.sliderColor.withOpacity(0.2),
            ),
            child: Slider(
              value: widget.boisson.teneurSucre,
              min: 0,
              max: 50,
              onChanged: null, // Non modifiable
            ),
          ),
          SizedBox(height: 24),
          // Switch pour les glaçons
          Text(
            'Ingrédients choisis',
            style: PizzeriaStyle.headerTextStyle,
          ),
          SwitchListTile(
            title: Text('Glaçons'),
            value: widget.boisson.avecGlacons,
            onChanged: (value) {
              setState(() {
                widget.boisson.avecGlacons = value;
              });
            },
          ),
          SizedBox(height: 24),
          // Radio buttons pour la quantité
          Text(
            'Quantité',
            style: PizzeriaStyle.headerTextStyle,
          ),
          RadioListTile<int>(
            title: Text('25 cl'),
            value: 0,
            groupValue: widget.boisson.quantite,
            onChanged: (value) {
              setState(() {
                widget.boisson.quantite = value!;
              });
            },
          ),
          RadioListTile<int>(
            title: Text('50 cl'),
            value: 1,
            groupValue: widget.boisson.quantite,
            onChanged: (value) {
              setState(() {
                widget.boisson.quantite = value!;
              });
            },
          ),
          RadioListTile<int>(
            title: Text('100 cl'),
            value: 2,
            groupValue: widget.boisson.quantite,
            onChanged: (value) {
              setState(() {
                widget.boisson.quantite = value!;
              });
            },
          ),
          SizedBox(height: 24),
          // Total
          Container(
            padding: EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              border: Border.all(color: Colors.black),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  'TOTAL',
                  style: PizzeriaStyle.priceTotalTextStyle,
                ),
                Text(
                  format.format(widget.boisson.prixSelonQuantite),
                  style: PizzeriaStyle.priceTotalTextStyle,
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          // Bouton commander
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade800,
              minimumSize: Size(double.infinity, 50),
            ),
            onPressed: () {
              // On ajoute la boisson au panier
              cart.addBoisson(widget.boisson);
              // On affiche un message de confirmation
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${widget.boisson.title} ajouté au panier'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(Icons.shopping_cart),
                SizedBox(width: 5),
                Text('Commander'),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBarWidget(1),
    );
  }
}

