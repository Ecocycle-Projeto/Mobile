import 'package:flutter/material.dart';
import 'package:email_validator/email_validator.dart';

class Cadastro extends StatefulWidget {
  const Cadastro({super.key});

  @override
  HomeState createState() => HomeState();
}

class HomeState extends State<Cadastro> {

  void navegarParaTela(BuildContext context, String nomeDaRota) {
    Navigator.pushNamed(context, nomeDaRota);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: 
          const Text('EcoCycle', style: TextStyle(color: Color.fromARGB(255, 0, 169, 6)),),
          backgroundColor: const Color.fromRGBO(4, 15, 15, 1),
          iconTheme: const IconThemeData(color: Color.fromARGB(255, 0, 167, 6)),
        ),
          drawer:  Drawer(        // 👈 menu lateral.
          backgroundColor: const Color.fromRGBO(45, 58, 58, 1),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget> [

            
          
            ElevatedButton(
               style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/home');
              },
              child: Text('Home'),
              ),

              ElevatedButton(
               style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              
              onPressed: () {
                print('Botão clicado!');
              },
              child: Text('Perfil'),
              ),

              ElevatedButton(
               style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              
              onPressed: () => navegarParaTela(context, '/servicos'),
              
              child: Text('Serviços'),
              ),

              ElevatedButton(
               style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              
              onPressed: () {
                print('Botão clicado!');
              },
              child: Text('Projeto'),
              ),

              ElevatedButton(
               style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              
              onPressed: () {
                print('Botão clicado!');
              },
              child: Text('EcoMap'),
              ),
              ElevatedButton(
               style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              
              onPressed: () {
                print('Botão clicado!');
              },
              child: Text('Quem Somos'),
              ),

                ElevatedButton(
               style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 13, vertical: 13),
                textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              
              onPressed: () {
                print('botão Clicado');
              },
              child: Text('Contato'),
              ),

            
          ],
        )
      ),
        backgroundColor: const Color.fromRGBO(4, 15, 15, 1),
        body: Center(
  child: SingleChildScrollView(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 40),

        // ÍCONE DE RECICLAGEM
        Image.asset('imagens/reciclageicon.png', width: 150, height: 150),

        SizedBox(height: 20),

        Text(
          "Ecocycle",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 20),

        // USERNAME
        _buildTextField(
          label: "Username",
          icon: Icons.person,
          obscure: false,
        ),

        SizedBox(height: 15),

        // EMAIL
        _buildTextField(
          label: "Email",
          icon: Icons.email,
          obscure: false,
        ),

        SizedBox(height: 15),

        // SENHA (OCULTA)
        _buildTextField(
          label: "Senha",
          icon: Icons.lock,
          obscure: true,
        ),

        SizedBox(height: 40),

        // BOTÃO DE REGISTRO
        Container(
          width: 280,
          height: 55,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF39D353),
              minimumSize: const Size(double.infinity, 55),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {},
            child: Text(
              "Registrar na Plataforma",
              style: TextStyle(
                fontSize: 18,
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontFamily: "monospace",
                    ),
                 ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
  required String label,
  required IconData icon,
  required bool obscure,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
      SizedBox(height: 5),
      Container(
        width: 280,
        height: 45,
        decoration: BoxDecoration(
          color: Color(0xFF1A2321),
          borderRadius: BorderRadius.circular(4),
        ),
        child: TextField(
          obscureText: obscure,
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.white),
            border: InputBorder.none,
          ),
        ),
      ),
    ],
  );
}

  
}