// To parse this JSON data, do
//
//     final student = studentFromJson(jsonString);

import 'dart:convert';

Student studentFromJson(String str) => Student.fromJson(json.decode(str));

String studentToJson(Student data) => json.encode(data.toJson());

class Student {
  String? nom;
  String? postnom;
  String? prenom;
  String? tel;
  String? adresse;

  Student({
    this.nom,
    this.postnom,
    this.prenom,
    this.tel,
    this.adresse,
  });

  factory Student.fromJson(Map<String, dynamic> json) => Student(
    nom: json["nom"],
    postnom: json["Postnom"],
    prenom: json["Prenom"],
    tel: json["tel"],
    adresse: json["Adresse"],
  );

  Map<String, dynamic> toJson() => {
    "nom": nom,
    "Postnom": postnom,
    "Prenom": prenom,
    "tel": tel,
    "Adresse": adresse,
  };
}
