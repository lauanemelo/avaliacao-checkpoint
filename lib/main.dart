import 'package:flutter/material.dart';

void main() {
  runApp(const UseDev());
}

class UseDev extends StatelessWidget {
  const UseDev({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "USE DEV",
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget produto(String nome, String preco, String imagem) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(10),
      color: Colors.grey[200],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(imagem,
              height: 300, width: double.infinity, fit: BoxFit.cover),
          const SizedBox(height: 20),
          Text(
            nome,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Poppins',
            ),
          ),
          Text(
            "R\$ $preco",
            style: const TextStyle(fontFamily: 'Poppins'),
          ),
        ],
      ),
    );
  }

  Widget categoria(String nome, String imagem) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(12),
            ),
            child: Container(
              color: const Color(0xff0c0033),
              child: Image.asset(
                imagem,
                height: 400,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 15),
          Text(
            nome,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Orbitron',
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Color(0xff0c0033),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
//estrutura appbar
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),

        leading: const Icon(Icons.menu),

        title: Image.asset(
          "assets/images/logo.png",
          height: 40,
        ),
        centerTitle: true,

        actions: const [
          Icon(Icons.person),
          SizedBox(width: 15),
          Icon(Icons.shopping_cart),
          SizedBox(width: 10),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                style: const TextStyle(fontFamily: 'Poppins'),
                decoration: InputDecoration(
                  hintText: "O que você procura?",
                  filled: true,
                  fillColor: Colors.grey[200],
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              color: const Color(0xff120033),
              child: Column(
                children: [
                  Image.asset("assets/images/cartaz.png",
                      height: 330,
                      width: double.infinity,
                      fit: BoxFit.cover),

                  const SizedBox(height: 5),

                  const Text(
                    "Hora de abraçar",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 40,
                      color: Color(0xFFFF55DF),
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Orbitron',
                    ),
                  ),

                  const Text(
                    "seu lado geek!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 40,
                      color: Color(0xFF8FFF24),
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Orbitron',
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {},
                    child: const Text("Ver as novidades!"),
                  ),

                  const SizedBox(height: 15),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Categorias",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 26,
                fontFamily: 'Orbitron',
              ),
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                "De roupas a gadgets tecnológicos temos tudo para atender suas paixões e hobbies com estilo e autenticidade.",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                  fontFamily: 'Poppins',
                ),
              ),
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  categoria("Roupas", "assets/images/roupas.png"),
                  categoria("Decoração", "assets/images/decoracao.png"),
                  categoria("Canecas", "assets/images/canecas.png"),
                  categoria("Acessórios", "assets/images/acessorios.png"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Promos especiais",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: 'Orbitron',
                fontSize: 23,
              ),
            ),

            const SizedBox(height: 10),
//produtos
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  produto("Camiseta Capy", "28,00", "assets/images/camisa capy.png"),
                  produto("Mousepad Café", "18,00", "assets/images/mousepad.png"),
                  produto("Caneca Bug", "28,00", "assets/images/caneca.png"),
                  produto("Boné 404", "25,00", "assets/images/bone.png"),
                  produto("Quadro While", "22,00", "assets/images/quadro.png"),
                ],
              ),
            ),

            const SizedBox(height: 10),

            TextButton(
              onPressed: () {},
              child: const Text(
                "Ver mais",
                style: TextStyle(fontFamily: 'Poppins'),
              ),
            ),
            const SizedBox(height: 30),
//final da pagina
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: const Color(0xFF8FFF24),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.orange, width: 2),
                    ),
                    child: const Text(
                      "Inscreva-se para ganhar descontos!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'Orbitron',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Cadastre seu email, receba novidades e descontos imperdíveis antes de todo mundo!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 2),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText:
                        "Digite seu melhor endereço de email",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      minimumSize:
                      const Size(double.infinity, 60),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Inscrever",
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'Poppins',
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

