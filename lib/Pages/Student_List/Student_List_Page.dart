import 'package:flutter/material.dart';

class StudentListPage extends StatefulWidget{
  @override
  State<StudentListPage> createState() => _StudentListPageState();
}

class _StudentListPageState extends State<StudentListPage> {
  @override
  Widget build(BuildContext context) {

  return Scaffold(
    appBar: AppBar(
      title: Text("UniverApp"),
      actions: [
        IconButton(
            onPressed:(){},
             icon: Icon (Icons.add)
        )
      ],
    ),

    body: Column(
      children: [
        Text("Liste des Etudiant",
          style: TextStyle(
            fontWeight: FontWeight.bold)),
            ListTile(
              title:  Text("Nom d\' Etudiant"),
              leading: Icon(Icons.person),
              trailing: Icon(Icons.arrow_forward),
              subtitle: Text("Email:xxxx@mail.com"),
            )
          ],
        )


  );
  }
}