import 'package:flutter/material.dart';
import 'package:ecocycle/home.dart';
import 'package:ecocycle/cadastro.dart';
import 'package:ecocycle/login.dart';
import 'package:ecocycle/servicos.dart';

void main() {
  runApp(MaterialApp(
    home: Home(), 
    routes: { 
      '/cadastro': (context) => Cadastro(),
      '/home': (context) => Home(),
      '/login': (context) => Login(),
      '/servicos': (context) => Servicos(),
     },
    debugShowCheckedModeBanner: false,
    initialRoute: '/',
  ));
}