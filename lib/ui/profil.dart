import 'package:flutter/material.dart';
import 'share/appbar_widget.dart';
import 'share/bottom_navigation_bar_widget.dart';
import 'share/pizzeria_style.dart';

// Page de profil avec formulaire d'édition
class Profil extends StatefulWidget {
  const Profil({Key? key}) : super(key: key);

  @override
  State<Profil> createState() => _ProfilState();
}

class _ProfilState extends State<Profil> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController(text: 'UnNOM');
  final _adresseController = TextEditingController(text: 'Rue du coq qui chante');
  final _mailController = TextEditingController(text: 'aa.aa@aa.fr');

  @override
  void dispose() {
    _nomController.dispose();
    _adresseController.dispose();
    _mailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget('Mon profil'),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(16.0),
          children: <Widget>[
            // Champ Nom
            TextFormField(
              controller: _nomController,
              decoration: InputDecoration(
                labelText: 'Nom',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer votre nom';
                }
                return null;
              },
            ),
            SizedBox(height: 16),
            // Champ Adresse
            TextFormField(
              controller: _adresseController,
              decoration: InputDecoration(
                labelText: 'Adresse',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer votre adresse';
                }
                return null;
              },
            ),
            SizedBox(height: 16),
            // Champ Mail
            TextFormField(
              controller: _mailController,
              decoration: InputDecoration(
                labelText: 'Mail',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer votre email';
                }
                if (!value.contains('@')) {
                  return 'Veuillez entrer un email valide';
                }
                return null;
              },
            ),
            SizedBox(height: 24),
            // Bouton Enregistrer
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  // TODO: Sauvegarder les données du profil
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Profil enregistré')),
                  );
                }
              },
              child: Text(
                'Enregistrer',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBarWidget(3),
    );
  }
}

