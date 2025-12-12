import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  HomeState createState() => HomeState();
}

class HomeState extends State<Home> {

  void navegarParaTela(BuildContext context, String nomeDaRota) {
    Navigator.pushNamed(context, nomeDaRota);
  }

 void openWebsite() async {
  const url = 'https://sites.google.com/view/ecocycle-projeto/in%C3%ADcio?authuser=1';
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Não foi possível abrir a URL: $url';
  }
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
              
              onPressed: () => navegarParaTela(context, '/home'),

              child: Text('Home'),
              ),

              ElevatedButton(
               style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              
              onPressed: () => navegarParaTela(context, '/login'),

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
              
              onPressed: openWebsite,
                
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
        body:
         Center(
          
          child: Column(
            children: [
              SizedBox(height: 100),
              Image.asset('imagens/reciclageicon.png', width: 200, height: 200),
              SizedBox(height: 50),
              const Text('Eco Cycle', style: TextStyle(fontSize: 30, color: Color.fromARGB(255, 255, 255, 255)),),
              SizedBox(height: 50),
              Container(
                width: 280,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                   backgroundColor: Color(0xFF39D353),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      ),
                  ),
                onPressed: () {},
                child: Text(
                  "Conheça Nossas Soluções",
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
  );
 }
}