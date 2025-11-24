import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/cart.dart';
import 'badge_widget.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  final int indexSelected;

  const BottomNavigationBarWidget(this.indexSelected, {Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, cart, child) {
        int _totalItems = cart.totalQuantity();

        return BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: indexSelected,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Accueil',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_shopping_cart_outlined),
              label: 'Commande',
            ),
            BottomNavigationBarItem(
              icon: _totalItems > 0
                  ? BadgeWidget(
                      child: Icon(Icons.shopping_cart),
                      value: _totalItems,
                      top: 0,
                      right: 6,
                    )
                  : Icon(Icons.shopping_cart_outlined),
              label: 'Panier',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profil',
            ),
          ],
          onTap: (index) {
            String page = '';
            switch (index) {
              case 0:
                // Accueil - on revient à la page principale
                Navigator.of(context).popUntil((route) => route.isFirst);
                break;
              case 2:
                page = '/panier';
                break;
              case 3:
                page = '/profil';
                break;
            }
            if (page.isNotEmpty) {
              Navigator.pushNamed(context, page);
            }
          },
        );
      },
    );
  }
}

