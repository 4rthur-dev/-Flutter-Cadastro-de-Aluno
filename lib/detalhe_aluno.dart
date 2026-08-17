import 'package:flutter/material.dart';

class DetalheAluno extends StatelessWidget {
  final String nome;
  final String email;
  final String curso;

  const DetalheAluno({
    super.key,

    required this.nome,
    required this.email,
    required this.curso
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detalhes do Aluno"),
        centerTitle: true,

        backgroundColor: Colors.deepPurpleAccent,

        foregroundColor: Colors.white,
      ),
      body: Padding(
          padding: EdgeInsetsGeometry.all(24),
        child: Center(
          child: Column(
            crossAxisAlignment: .center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.black,
                child: Icon(
                  Icons.person,
                  size: 70,
                  color: Colors.white,
                ),
              ),
              SizedBox(
                height: 16,
              ),

              Text(
                nome,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: .center,
              ),

              SizedBox(
                height: 20,
              ),

              Card(
                elevation: 10,
                child: Padding(
                    padding: EdgeInsetsGeometry.all(18),
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(
                            Icons.email,
                            color: Colors.black
                          ),
                          title: Text("Email"),
                          subtitle: Text(email),
                        ),

                        ListTile(
                          leading: Icon(
                            Icons.school,
                            color: Colors.black,
                          ),
                          title: Text("Curso"),
                          subtitle: Text(curso),
                        ),

                      ],
                    ),
                ),
              ),

              SizedBox(
                height: 70,
              ),
              ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.deepPurpleAccent,
                      fixedSize: Size(420, 40)
                  ),
                  child: Text("Voltar"))
            ],
          ),
        ),
      ),
    );
  }
}
