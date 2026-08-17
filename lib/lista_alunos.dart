import 'dart:convert';
import 'package:flutter/material.dart';
import '../widgets/aluno_card.dart';


List<Map<String, String>> alunosCadastrados = [

];
class ListarAlunos extends StatelessWidget {
  const ListarAlunos({super.key,});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lista de Alunos"),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,

        foregroundColor: Colors.white,
      ),
      body: Padding(
          padding: EdgeInsetsGeometry.all(16),
        child: ListView(
          children: [
            Text(
              "Toque em um aluno para vizualizar as informações",
              style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold
              ),
              textAlign: .center,
            ),
            SizedBox(
              height: 40,
            ),
            //Percorre a lista de alunos (alunosCadastrados)
            for(var a in alunosCadastrados)
            AlunoCard(
                nome: a['nome']!,
                email: a['email']!,
                curso: a['curso']!
            ),

          ],
        ),
      ),
    );
  }
}
