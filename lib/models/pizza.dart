import 'option_item.dart';

class Pizza {
  final int id;
  final String title;
  final String garniture;
  final String image;
  final double price;

  // La sélection de l'utilisateur
  int pate = 0;
  int taille = 1;
  int sauce = 0;

  // Les options possibles
  static final List<OptionItem> pates = [
    OptionItem(0, "Pâte fine"),
    OptionItem(1, "Pâte épaisse", 2),
  ];

  static final List<OptionItem> tailles = [
    OptionItem(0, "Small", -1),
    OptionItem(1, "Medium"),
    OptionItem(2, "Large", 2),
    OptionItem(3, "Extra Large", 4),
  ];

  static final List<OptionItem> sauces = [
    OptionItem(0, "Base sauce tomate"),
    OptionItem(1, "Sauce Samouraï", 2),
  ];

  Pizza(this.id, this.title, this.garniture, this.image, this.price);

  Pizza.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        title = json['title'],
        garniture = json['garniture'],
        image = json['image'],
        price = (json['price'] is int) ? json['price'].toDouble() : json['price'];

  // Calcul du prix total avec les options
  double get total {
    double total = price;
    total += pates[pate].supplement;
    total += tailles[taille].supplement;
    total += sauces[sauce].supplement;
    return total;
  }
}

