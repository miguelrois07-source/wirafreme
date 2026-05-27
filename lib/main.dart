import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Wireframe 2 Colunas"),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              // Cabeçalho
              Container(
                height: 80,
                width: double.infinity,
                color: Colors.grey[400],
                child: const Center(
                  child: Text(
                    "HEADER",
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Duas colunas
              Expanded(
                child: Row(
                  children: [

                    // Coluna esquerda
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        color: Colors.grey[300],
                        child: const Center(
                          child: Text(
                            "COLUNA 1",
                            style: TextStyle(fontSize: 20),
                          ),
                        ),
                      ),
                    ),

                    // Coluna direita
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(left: 10),
                        color: Colors.grey[500],
                        child: const Center(
                          child: Text(
                            "COLUNA 2",
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Rodapé
              Container(
                height: 60,
                width: double.infinity,
                color: Colors.black87,
                child: const Center(
                  child: Text(
                    "FOOTER",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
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
}