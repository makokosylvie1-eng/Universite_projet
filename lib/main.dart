import 'package:flutter/material.dart';
import 'package:universiter/Pages/Student_List/Student_List_Page.dart';
import './Pages/Student_Form/Student_Form_Page.dart';

void main() {
  runApp(MonAppli());
}

class MonAppli extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:StudentListPage() ,
    );
  }
}