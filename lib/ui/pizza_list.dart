import 'package:flutter/material.dart';
import '../models/pizza.dart';
import '../models/pizza_data.dart';
import '../services/pizzeria_service.dart';
import 'pizza_details.dart';
import 'share/buy_button_widget.dart';
import 'share/appbar_widget.dart';
import 'share/pizzeria_style.dart';

class PizzaList extends StatefulWidget {
  const PizzaList({Key? key}) : super(key: key);

  @override
  State<PizzaList> createState() => PizzaListState();
}

class PizzaListState extends State<PizzaList> {
  // Future qui contiendra la liste des pizzas récupérées depuis le serveur
  late Future<List<Pizza>> _pizzas;
  // Service pour récupérer les pizzas depuis l'API
  PizzeriaService _service = PizzeriaService();

  @override
  void initState() {
    super.initState();
    // On charge les pizzas dès que le widget est créé
    _pizzas = _service.fetchPizzas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget('Nos Pizzas'),
      body: FutureBuilder<List<Pizza>>(
        future: _pizzas,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            // Les données sont là, on affiche la liste
            return _buildListView(snapshot.data!);
          } else if (snapshot.hasError) {
            // Oups, erreur de connexion ou autre problème
            // On utilise les données statiques en secours
            return _buildListView(PizzaData.buildList());
          }
          // On attend encore les données, on affiche un loader
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  // Construit la liste de toutes les pizzas
  _buildListView(List<Pizza> pizzas) {
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: pizzas.length,
      itemBuilder: (context, index) {
        return _buildRow(pizzas[index]);
      },
    );
  }

  // Construit une carte pour une pizza
  _buildRow(Pizza pizza) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(18.0),
          top: Radius.circular(2.0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // On peut cliquer sur la carte pour voir les détails
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PizzaDetails(pizza),
                ),
              );
            },
            child: _buildPizzaDetails(pizza),
          ),
          // Le bouton pour commander
          BuyButtonWidget(pizza),
        ],
      ),
    );
  }

  // Affiche les détails d'une pizza (image, nom, garniture)
  _buildPizzaDetails(Pizza pizza) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        ListTile(
          leading: Icon(Icons.local_pizza),
          title: Text(pizza.title),
          subtitle: Text(pizza.garniture),
        ),
        // Image chargée depuis le serveur
        Image.network(
          pizza.image,
          height: 128,
          width: MediaQuery.of(context).size.width,
          fit: BoxFit.fitWidth,
          cacheWidth: (MediaQuery.of(context).size.width * 2).toInt(),
          // Pendant le chargement, on affiche un loader
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              height: 128,
              width: MediaQuery.of(context).size.width,
              color: Colors.grey[300],
              child: Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                      : null,
                ),
              ),
            );
          },
          // Si l'image ne charge pas, on affiche une icône
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: 128,
              width: MediaQuery.of(context).size.width,
              color: Colors.grey[300],
              child: Icon(Icons.local_pizza, size: 60),
            );
          },
        ),
        Container(
          padding: const EdgeInsets.all(4.0),
          child: Text(pizza.garniture),
        ),
      ],
    );
  }
}

