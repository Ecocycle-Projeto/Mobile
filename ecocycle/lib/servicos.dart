import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Servicos extends StatefulWidget {
  const Servicos({super.key});

  @override
  State<Servicos> createState() => _HomeServicosPageState();
}

void openWebsite() async {
  const url = 'https://sites.google.com/view/ecocycle-projeto/in%C3%ADcio?authuser=1';
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Não foi possível abrir a URL: $url';
  }
}

class _HomeServicosPageState extends State<Servicos> {
  List<Map<String, dynamic>> servicosDestaque = [];
  List<Map<String, dynamic>> servicosFavoritos = [];

  void adicionarServico() {
    // Exemplo de card criado (fixo só para demonstração)
    final novoServico = {
      "nome": "Serviço de Coletas",
      "nota": 4.5,
    };

    setState(() {
      servicosDestaque.add(novoServico);
    });
  }

  Widget buildTitulo(String texto) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF2ecc71),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        texto,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontFamily: 'Montserrat',
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget buildCardServico(Map<String, dynamic> servico) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF1d1f1e),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          const SizedBox(height: 10),

          // ⭐ Nota
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, color: Colors.green, size: 20),
              const SizedBox(width: 4),
              Text(
                servico["nota"].toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: 'Montserrat',
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          // Nome serviço
          Text(
            servico["nome"],
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 12),

          // Botão detalhes
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2ecc71),
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {},
              child: const Text(
                "Detalhes",
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  void navegarParaTela(BuildContext context, String nomeDaRota) {
    Navigator.pushNamed(context, nomeDaRota);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ❗❗ AQUI entra o SEU AppBar original
      appBar: AppBar(
          title: 
          const Text('EcoCycle', style: TextStyle(color: Color.fromARGB(255, 0, 169, 6)),),
          backgroundColor: const Color.fromRGBO(4, 15, 15, 1),
          iconTheme: const IconThemeData(color: Color.fromARGB(255, 0, 167, 6)),

          actions: [
          IconButton(
            icon: const Icon(Icons.add_circle, color: Colors.green, size: 30),
            onPressed: adicionarServico,
          ),
        ],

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

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título 1
            buildTitulo("Serviços em Destaque"),

            // GRID dos destaques
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: servicosDestaque
                  .map((servico) => buildCardServico(servico))
                  .toList(),
            ),

            const SizedBox(height: 20),

            // Título 2
            buildTitulo("Serviços Favoritos"),

            // GRID favoritos
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: servicosFavoritos
                  .map((servico) => buildCardServico(servico))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
