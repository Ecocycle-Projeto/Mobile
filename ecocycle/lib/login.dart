import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  HomeState createState() => HomeState();
}

class HomeState extends State<Login> {

  void navegarParaTela(BuildContext context, String nomeDaRota) {
    Navigator.pushNamed(context, nomeDaRota);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'EcoCycle',
          style: TextStyle(color: Color.fromARGB(255, 0, 169, 6)),
        ),
        backgroundColor: const Color.fromRGBO(4, 15, 15, 1),
        iconTheme:
            const IconThemeData(color: Color.fromARGB(255, 0, 167, 6)),
      ),

      drawer: Drawer(
        backgroundColor: const Color.fromRGBO(45, 58, 58, 1),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle:
                    TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              onPressed: () {},
              child: Text('Home'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle:
                    TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              onPressed: () {},
              child: Text('Perfil'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle:
                    TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              onPressed: () {},
              child: Text('Serviços'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle:
                    TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              onPressed: () {},
              child: Text('Projeto'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle:
                    TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              onPressed: () {},
              child: Text('EcoMap'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle:
                    TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              onPressed: () {},
              child: Text('Quem Somos'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 13, vertical: 13),
                textStyle:
                    TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              onPressed: () {},
              child: Text('Contato'),
            ),
          ],
        ),
      ),

      backgroundColor: const Color.fromRGBO(4, 15, 15, 1),

      // ---------------------------
      //         LOGIN BODY
      // ---------------------------
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 40),

              Image.asset(
                'imagens/reciclageicon.png',
                width: 150,
                height: 150,
              ),

              SizedBox(height: 20),

              Text(
                "Ecocycle",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 30),

              // EMAIL
              _buildTextField(
                label: "Email",
                icon: Icons.email,
                obscure: false,
              ),

              SizedBox(height: 15),

              // SENHA
              _buildTextField(
                label: "Senha",
                icon: Icons.lock,
                obscure: true,
              ),

              SizedBox(height: 35),

              // BOTÃO LOGIN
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
                    "Entrar na Plataforma",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontFamily: "monospace",
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // ESQUECEU A SENHA
              Text(
                "Esqueceu sua senha?",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                  decoration: TextDecoration.underline,
                ),
              ),

              SizedBox(height: 25),

              // LINHA
              Container(
                width: 260,
                height: 1,
                color: Colors.white24,
              ),

              SizedBox(height: 25),

              // CRIAR CONTA LINK
              TextButton(
                onPressed: () => navegarParaTela(context, '/cadastro'),
              child: const Text(
                  "Não possui conta? Crie uma agora!",
              style: TextStyle(
              color: Colors.white70 ,
              fontSize: 16,
              fontWeight: FontWeight.bold,
                 ),
               ),
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------
//                          MÉTODO PERSONALIZADO
// ---------------------------------------------------------------------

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
