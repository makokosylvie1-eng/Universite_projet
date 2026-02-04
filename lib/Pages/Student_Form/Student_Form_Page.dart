import 'package:flutter/material.dart'; //la bibliothèque Flutter qui fournit :AppBar, Text, TextField, Button, Icônes

class StudentFormPage extends StatefulWidget {
  @override
  State<StudentFormPage> createState() => _StudentFormPageState();
}

class _StudentFormPageState extends State<StudentFormPage> {
  var nomCtrl = TextEditingController();
  var postnomCtrl = TextEditingController();
  var prenomCtrl = TextEditingController();
  var telCtrl = TextEditingController();
  var adresseCtrl = TextEditingController();

  bool chargementCours = false;
  bool isValid = true;


  @override
  //context permet à Flutter de savoir où se situe le widget dans l’arbre.
  Widget build(BuildContext context) {

    print("Etat du Chargement $chargementCours");
    print("Buil Execution. ISVALID: $isValid!!");
    return Scaffold(
      
      appBar: AppBar(
        title: Text('FORMULAIRE D\'INSCRIPTION', style: TextStyle(color: Colors.blue),) ,
        actions: [
          Icon(Icons.add,size: 30, color: Colors.blueAccent,),
          Icon(Icons.person, size: 30, color: Colors.blueAccent,),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),//permet de centrer notre zone de texte
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, //permet de decaller a gauche
            children: [
              Text('Saisir Nom'),
              TextField(
                  controller: nomCtrl,
                  onChanged: (valeurSaisi){
                    //setState(() {});
                  },
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)
                      )
                  )
              ),
              SizedBox(height: 15),
              Text('Saisir PostNom'),
              TextField(
                  controller: postnomCtrl,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)
                      )
                  )
              ),
              SizedBox(height: 15),
              Text('Saisir Prénom'),
              TextField(
                  controller: prenomCtrl,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)
                      )
                  )
              ),
              SizedBox(height: 15),
              Text('Saisir Numéro de téléphone'),
              TextField(
                  controller: telCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: "Ex: 0845962698",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)
                      )
                  )
              ),
              SizedBox(height: 15),
              Text('Saisir Adresse'),
              TextField(
                  controller: adresseCtrl,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)
                      )
                  )
              ),
              SizedBox(height: 20),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor:  Colors.blue),
                    onPressed: !isValid? null: () async{
                    var nom = nomCtrl.text; // recuperer ce que l'utilisateur tape
                    var postnom = postnomCtrl.text;
                    var prenom = prenomCtrl.text;
                    var tel = telCtrl.text;
                    var adresse = adresseCtrl.text;

                    var isValidForm =nom.isNotEmpty;
                    if(!isValidForm){
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("nom est obligatoire"),
                            backgroundColor: Colors.red
                          )
                      );
                      return;
                    }

                    print("Nom $nom");
                    print("postnom $postnom");
                    print("prenom $prenom");
                    print("tel $tel");
                    print("adresse $adresse");
                    chargementCours = true; // simulation du chargement
                    setState(() {});
                    await Future.delayed(Duration(seconds: 5));
                    chargementCours = false;
                    setState((){});

                  },
                  child: chargementCours?
                      CircularProgressIndicator():
                  Text("Soumettre", style: TextStyle(color: Colors.white),))
            ],
          ),

        ),
      ),
    );
  }
}