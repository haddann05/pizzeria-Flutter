import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/menu.dart';
import 'models/cart.dart';
import 'ui/pizza_list.dart';
import 'ui/share/appbar_widget.dart';
import 'ui/panier.dart';
import 'ui/profil.dart';
import 'ui/boisson_list.dart';
import 'ui/commande.dart';

// Point d'entrée de l'application
void main() {
  // On initialise le panier au démarrage pour qu'il soit accessible partout
  runApp(
    ChangeNotifierProvider(
      create: (context) => Cart(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pizzéria',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MyHomePage(title: 'Notre pizzéria'),
      // Routes nommées pour la navigation
      routes: {
        '/panier': (context) => Panier(),
        '/profil': (context) => Profil(),
        '/boissons': (context) => BoissonList(),
        '/commande': (context) => Commande(),
      },
    );
  }
}

class MyHomePage extends StatelessWidget {
  final String title;
  MyHomePage({required this.title, Key? key}) : super(key: key);

  // Les différentes catégories du menu
  final List<Menu> _menus = [
    Menu(1, 'Entrées', 'entree.png', Colors.lightGreen),
    Menu(2, 'Pizzas', 'pizza.png', Colors.redAccent),
    Menu(3, 'Desserts', 'dessert.png', Colors.brown),
    Menu(4, 'Boissons', 'boisson.png', Colors.lightBlue),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title),
      body: Center(
        child: ListView.builder(
          itemCount: _menus.length,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                switch (_menus[index].type) {
                  case 2: // Pizzas
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PizzaList(),
                      ),
                    );
                    break;
                  case 4: // Boissons
                    Navigator.pushNamed(context, '/boissons');
                    break;
                  // TODO: Ajouter les autres catégories (Entrées, Desserts)
                }
              },
              child: _buildRow(_menus[index]),
            );
          },
          itemExtent: 188,
        ),
      ),
    );
  }

  // Construit une ligne du menu avec l'image et le titre
  _buildRow(Menu menu) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: menu.color,
        borderRadius: BorderRadius.all(Radius.circular(20.0)),
      ),
      margin: EdgeInsets.all(4.0),
      child: Column(
        children: <Widget>[
          Expanded(
            child: Image.asset(
              'assets/images/menus/${menu.image}',
              fit: BoxFit.fitWidth,
              // Si l'image n'existe pas, on affiche une icône à la place
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: menu.color.withOpacity(0.3),
                  child: Icon(
                    Icons.restaurant_menu,
                    size: 60,
                    color: Colors.white,
                  ),
                );
              },
            ),
          ),
          Container(
            height: 50,
            child: Center(
              child: Text(
                menu.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Roboto',
                  fontSize: 28,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
