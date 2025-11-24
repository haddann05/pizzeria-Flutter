import 'package:flutter/material.dart';
import '../models/pizza.dart';
import '../models/option_item.dart';
import 'share/pizzeria_style.dart';
import 'share/buy_button_widget.dart';
import 'share/total_widget.dart';
import 'share/appbar_widget.dart';

// Page de détails d'une pizza avec les options de personnalisation
class PizzaDetails extends StatefulWidget {
  final Pizza pizza;

  PizzaDetails(this.pizza, {Key? key}) : super(key: key);

  @override
  _PizzaDetailsState createState() => _PizzaDetailsState();
}

class _PizzaDetailsState extends State<PizzaDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(widget.pizza.title),
      body: ListView(
        padding: EdgeInsets.all(4.0),
        children: <Widget>[
          // Titre de la pizza
          Text(
            widget.pizza.title,
            style: PizzeriaStyle.pageTitleTextStyle,
          ),
          // Image de la pizza
          Image.network(
            widget.pizza.image,
            height: 180,
            width: MediaQuery.of(context).size.width,
            fit: BoxFit.fitWidth,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 180,
                width: MediaQuery.of(context).size.width,
                color: Colors.grey[300],
                child: Icon(Icons.local_pizza, size: 80),
              );
            },
          ),
          // Section recette
          Text(
            'Recette',
            style: PizzeriaStyle.headerTextStyle,
          ),
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Text(widget.pizza.garniture),
          ),
          // Options de personnalisation
          Text(
            'Pâte et taille sélectionnées',
            style: PizzeriaStyle.headerTextStyle,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              Expanded(child: _buildDropDownPates()),
              Expanded(child: _buildDropDownTailles()),
            ],
          ),
          Text(
            'Sauce sélectionnées',
            style: PizzeriaStyle.headerTextStyle,
          ),
          _buildDropDownSauces(),
          // Prix total avec les options
          TotalWidget(widget.pizza.total),
          // Bouton pour commander
          BuyButtonWidget(widget.pizza),
        ],
      ),
    );
  }

  // Dropdown pour choisir le type de pâte
  _buildDropDownPates() {
    return DropdownButton<OptionItem>(
      isExpanded: true,
      value: Pizza.pates[widget.pizza.pate],
      items: _buildDropDownItem(Pizza.pates),
      onChanged: (item) {
        setState(() {
          widget.pizza.pate = item!.value;
        });
      },
    );
  }

  // Dropdown pour choisir la taille
  _buildDropDownTailles() {
    return DropdownButton<OptionItem>(
      isExpanded: true,
      value: Pizza.tailles[widget.pizza.taille],
      items: _buildDropDownItem(Pizza.tailles),
      onChanged: (item) {
        setState(() {
          widget.pizza.taille = item!.value;
        });
      },
    );
  }

  // Dropdown pour choisir la sauce
  _buildDropDownSauces() {
    return DropdownButton<OptionItem>(
      isExpanded: true,
      value: Pizza.sauces[widget.pizza.sauce],
      items: _buildDropDownItem(Pizza.sauces),
      onChanged: (item) {
        setState(() {
          widget.pizza.sauce = item!.value;
        });
      },
    );
  }

  // Génère les items d'un dropdown à partir d'une liste d'options
  List<DropdownMenuItem<OptionItem>> _buildDropDownItem(List<OptionItem> list) {
    return Iterable.generate(
      list.length,
      (i) => DropdownMenuItem<OptionItem>(
        value: list[i],
        child: Text(list[i].name),
      ),
    ).toList();
  }
}

