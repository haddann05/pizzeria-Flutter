import 'package:flutter/foundation.dart';
import 'pizza.dart';
import 'boisson.dart';

// Enum pour différencier les types de produits
enum ProductType { pizza, boisson }

// Représente un item dans le panier avec sa quantité
class CartItem {
  final Pizza? pizza;
  final Boisson? boisson;
  final ProductType type;
  int quantity;

  CartItem.pizza(this.pizza, [this.quantity = 1])
      : boisson = null,
        type = ProductType.pizza;

  CartItem.boisson(this.boisson, [this.quantity = 1])
      : pizza = null,
        type = ProductType.boisson;

  // Prix de l'item selon son type
  double get price {
    if (type == ProductType.pizza && pizza != null) {
      return pizza!.total;
    } else if (type == ProductType.boisson && boisson != null) {
      return boisson!.prixSelonQuantite;
    }
    return 0.0;
  }

  // Titre de l'item
  String get title {
    if (type == ProductType.pizza && pizza != null) {
      return pizza!.title;
    } else if (type == ProductType.boisson && boisson != null) {
      return boisson!.title;
    }
    return '';
  }

  // Image de l'item
  String get image {
    if (type == ProductType.pizza && pizza != null) {
      return pizza!.image;
    } else if (type == ProductType.boisson && boisson != null) {
      return boisson!.image;
    }
    return '';
  }

  // ID de l'item
  int get id {
    if (type == ProductType.pizza && pizza != null) {
      return pizza!.id;
    } else if (type == ProductType.boisson && boisson != null) {
      return boisson!.id;
    }
    return 0;
  }
}

// Le panier qui gère les produits commandés
// Utilise ChangeNotifier pour notifier les widgets quand il change
class Cart extends ChangeNotifier {
  // Liste privée des items dans le panier
  List<CartItem> _items = [];

  // Retourne le nombre d'items différents dans le panier
  int totalItems() {
    return _items.length;
  }

  // Récupère un item à un index donné
  CartItem getCartItem(int index) {
    return _items[index];
  }

  // Ajoute une pizza au panier ou incrémente sa quantité s'il existe déjà
  void addProduct(Pizza pizza) {
    int index = findCartItemIndex(ProductType.pizza, pizza.id);
    if (index == -1) {
      // Nouveau produit, on l'ajoute
      _items.add(CartItem.pizza(pizza));
    } else {
      // Le produit existe déjà, on augmente juste la quantité
      CartItem item = _items[index];
      item.quantity++;
    }
    // On notifie tous les widgets qui écoutent le panier
    notifyListeners();
  }

  // Ajoute une boisson au panier ou incrémente sa quantité s'il existe déjà
  void addBoisson(Boisson boisson) {
    int index = findCartItemIndex(ProductType.boisson, boisson.id);
    if (index == -1) {
      // Nouveau produit, on l'ajoute
      _items.add(CartItem.boisson(boisson));
    } else {
      // Le produit existe déjà, on augmente juste la quantité
      CartItem item = _items[index];
      item.quantity++;
    }
    notifyListeners();
  }

  // Retire une pizza du panier ou décrémente sa quantité
  void removeProduct(Pizza pizza) {
    int index = findCartItemIndex(ProductType.pizza, pizza.id);
    if (index != -1) {
      CartItem item = _items[index];
      item.quantity--;
      // Si la quantité arrive à 0, on supprime complètement l'item
      if (item.quantity == 0) {
        _items.removeAt(index);
      }
    }
    notifyListeners();
  }

  // Retire une boisson du panier ou décrémente sa quantité
  void removeBoisson(Boisson boisson) {
    int index = findCartItemIndex(ProductType.boisson, boisson.id);
    if (index != -1) {
      CartItem item = _items[index];
      item.quantity--;
      // Si la quantité arrive à 0, on supprime complètement l'item
      if (item.quantity == 0) {
        _items.removeAt(index);
      }
    }
    notifyListeners();
  }

  // Trouve l'index d'un produit dans le panier par son type et son ID
  int findCartItemIndex(ProductType type, int id) {
    return _items.indexWhere((element) =>
        element.type == type &&
        ((type == ProductType.pizza && element.pizza?.id == id) ||
            (type == ProductType.boisson && element.boisson?.id == id)));
  }

  // Calcule le total HT (Hors Taxes)
  double getTotalHT() {
    double total = 0.0;
    for (var item in _items) {
      total += item.price * item.quantity;
    }
    return total;
  }

  // Calcule la TVA (20%)
  double getTVA() {
    return getTotalHT() * 0.20;
  }

  // Calcule le total TTC (Toutes Taxes Comprises)
  double getTotalTTC() {
    return getTotalHT() + getTVA();
  }

  // Retourne le nombre total de produits (en comptant les quantités)
  int totalQuantity() {
    int total = 0;
    for (var item in _items) {
      total += item.quantity;
    }
    return total;
  }

  // Alias pour getTotalTTC() - utilisé par certains widgets
  double totalPrice() {
    return getTotalTTC();
  }
}

