import 'package:flutter/material.dart';

class Boisson {
  final int id;
  final String title;
  final String image;
  final double price;
  final double teneurSucre; // en grammes pour 100ml

  // Options de personnalisation
  bool avecGlacons = false;
  int quantite = 0; // 0 = 25cl, 1 = 50cl, 2 = 100cl

  static final List<String> quantites = [
    '25 cl',
    '50 cl',
    '100 cl',
  ];

  Boisson(this.id, this.title, this.image, this.price, this.teneurSucre);

  // Prix selon la quantité choisie
  double get prixSelonQuantite {
    switch (quantite) {
      case 0: // 25cl
        return price;
      case 1: // 50cl
        return price * 1.8;
      case 2: // 100cl
        return price * 3.2;
      default:
        return price;
    }
  }

  // Couleur du slider selon la teneur en sucre
  Color get sliderColor {
    if (teneurSucre < 15) {
      return Colors.green;
    } else if (teneurSucre < 30) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }
}

