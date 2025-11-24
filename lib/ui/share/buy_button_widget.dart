import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/pizza.dart';
import '../../models/cart.dart';

// Bouton pour ajouter une pizza au panier
class BuyButtonWidget extends StatelessWidget {
  final Pizza _pizza;

  const BuyButtonWidget(this._pizza, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // On récupère le panier depuis le provider
    // listen: false car on n'a pas besoin de se mettre à jour quand le panier change
    var cart = Provider.of<Cart>(context, listen: false);
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: <Widget>[
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red.shade800,
          ),
          onPressed: () {
            print('Commander une pizza');
            // On ajoute la pizza au panier
            cart.addProduct(_pizza);
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(Icons.shopping_cart),
              SizedBox(width: 5),
              Text('Commander'),
            ],
          ),
        ),
      ],
    );
  }
}

