import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/cart.dart';
import 'share/pizzeria_style.dart';
import 'share/appbar_widget.dart';
import 'share/bottom_navigation_bar_widget.dart';

// Page principale du panier
class Panier extends StatelessWidget {
  const Panier({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget('Mon panier'),
      body: Column(
        children: <Widget>[
          // Liste des produits dans le panier
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: _CartList(),
            ),
          ),
          // Total et bouton de validation
          _CartTotal(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBarWidget(2),
    );
  }
}

// Widget qui affiche la liste des items du panier
class _CartList extends StatelessWidget {
  const _CartList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final format = NumberFormat("##.00 €");
    // On écoute les changements du panier pour se mettre à jour automatiquement
    return Consumer<Cart>(
      builder: (context, cart, child) {
        return ListView.builder(
          itemCount: cart.totalItems(),
          itemBuilder: (context, index) {
            return _CartItemWidget(
              cartItem: cart.getCartItem(index),
              format: format,
            );
          },
        );
      },
    );
  }
}

// Widget pour afficher un item du panier
class _CartItemWidget extends StatelessWidget {
  final CartItem cartItem;
  final NumberFormat format;

  const _CartItemWidget({
    required this.cartItem,
    required this.format,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // On récupère le panier pour pouvoir modifier les quantités
    final cart = Provider.of<Cart>(context, listen: false);
    
    return Card(
      margin: EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Row(
          children: <Widget>[
            // Image du produit (pizza ou boisson)
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                cartItem.image,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                cacheWidth: 160,
                cacheHeight: 160,
                errorBuilder: (context, error, stackTrace) {
                  // Si l'image ne charge pas, on affiche une icône selon le type
                  return Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[300],
                    child: Icon(
                      cartItem.type == ProductType.pizza
                          ? Icons.local_pizza
                          : Icons.local_drink,
                      size: 40,
                    ),
                  );
                },
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // Nom du produit
                  Text(
                    cartItem.title,
                    style: PizzeriaStyle.headerTextStyle,
                  ),
                  // Prix unitaire
                  Text(
                    format.format(cartItem.price),
                    style: PizzeriaStyle.itemPriceTextStyle,
                  ),
                  SizedBox(height: 8),
                  // Contrôles de quantité et sous-total
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      // Boutons + et - pour modifier la quantité
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          IconButton(
                            icon: Icon(Icons.remove),
                            onPressed: () {
                              // On retire selon le type de produit
                              if (cartItem.type == ProductType.pizza && cartItem.pizza != null) {
                                cart.removeProduct(cartItem.pizza!);
                              } else if (cartItem.type == ProductType.boisson && cartItem.boisson != null) {
                                cart.removeBoisson(cartItem.boisson!);
                              }
                            },
                          ),
                          // La quantité se met à jour automatiquement grâce au Consumer
                          Consumer<Cart>(
                            builder: (context, cart, child) {
                              return Text(
                                '${cartItem.quantity}',
                                style: TextStyle(fontSize: 18),
                              );
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.add),
                            onPressed: () {
                              // On ajoute selon le type de produit
                              if (cartItem.type == ProductType.pizza && cartItem.pizza != null) {
                                cart.addProduct(cartItem.pizza!);
                              } else if (cartItem.type == ProductType.boisson && cartItem.boisson != null) {
                                cart.addBoisson(cartItem.boisson!);
                              }
                            },
                          ),
                        ],
                      ),
                      // Sous-total pour cet item
                      Flexible(
                        child: Consumer<Cart>(
                          builder: (context, cart, child) {
                            return Text(
                              'Sous-total: ${format.format(cartItem.price * cartItem.quantity)}',
                              style: PizzeriaStyle.subPriceTextStyle,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.end,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget qui affiche le total et le bouton de validation
class _CartTotal extends StatelessWidget {
  const _CartTotal({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final format = NumberFormat("###.00 €");
    return Container(
      padding: EdgeInsets.all(12.0),
      height: 220,
      child: Consumer<Cart>(
        builder: (context, cart, child) {
          final double _total = cart.totalPrice();
          
          // Si le panier est vide, on affiche un message
          if (_total == 0) {
            return Center(
              child: Text(
                'Aucun produit',
                style: PizzeriaStyle.priceTotalTextStyle,
              ),
            );
          } else {
            // Sinon, on affiche le récapitulatif des prix
            return Column(
              children: <Widget>[
                Table(
                  children: <TableRow>[
                    TableRow(
                      children: <Widget>[
                        Text('TOTAL HT', style: PizzeriaStyle.priceTotalTextStyle),
                        Text(
                          format.format(cart.getTotalHT()),
                          style: PizzeriaStyle.priceTotalTextStyle,
                          textAlign: TextAlign.end,
                        ),
                      ],
                    ),
                    TableRow(
                      children: <Widget>[
                        Text('TVA', style: PizzeriaStyle.priceTotalTextStyle),
                        Text(
                          format.format(cart.getTVA()),
                          style: PizzeriaStyle.priceTotalTextStyle,
                          textAlign: TextAlign.end,
                        ),
                      ],
                    ),
                    TableRow(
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
                SizedBox(height: 16),
                // Bouton pour valider la commande
                Container(
                  padding: EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      minimumSize: Size(double.infinity, 50),
                    ),
                    child: Text(
                      'VALIDER LE PANIER',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    onPressed: () {
                      // On navigue vers la page de commande
                      Navigator.pushNamed(context, '/commande');
                    },
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
