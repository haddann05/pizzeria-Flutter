import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/boisson.dart';
import '../models/boisson_data.dart';
import '../models/cart.dart';
import 'boisson_details.dart';
import 'share/appbar_widget.dart';
import 'share/bottom_navigation_bar_widget.dart';

// Page qui affiche la liste des boissons
class BoissonList extends StatefulWidget {
  const BoissonList({Key? key}) : super(key: key);

  @override
  State<BoissonList> createState() => _BoissonListState();
}

class _BoissonListState extends State<BoissonList> {
  List<Boisson> boissons = [];

  @override
  void initState() {
    super.initState();
    boissons = BoissonData.buildList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget('Nos boissons'),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: boissons.length,
        itemBuilder: (context, index) {
          return _buildRow(boissons[index]);
        },
      ),
      bottomNavigationBar: BottomNavigationBarWidget(1),
    );
  }

  // Construit une ligne pour une boisson
  _buildRow(Boisson boisson) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Row(
          children: <Widget>[
            // Image de la boisson
            Image.network(
              boisson.image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 80,
                  height: 80,
                  color: Colors.grey[300],
                  child: Icon(Icons.local_drink, size: 40),
                );
              },
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    boisson.title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  // Slider pour la teneur en sucre (non modifiable)
                  Text('Teneur en sucre'),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: boisson.sliderColor,
                      inactiveTrackColor: boisson.sliderColor.withOpacity(0.3),
                      thumbColor: boisson.sliderColor,
                      overlayColor: boisson.sliderColor.withOpacity(0.2),
                    ),
                    child: Slider(
                      value: boisson.teneurSucre,
                      min: 0,
                      max: 50,
                      onChanged: null, // Non modifiable
                    ),
                  ),
                ],
              ),
            ),
            // Bouton commander
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade800,
              ),
              onPressed: () {
                // On navigue vers les détails de la boisson
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BoissonDetails(boisson),
                  ),
                );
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
        ),
      ),
    );
  }
}

