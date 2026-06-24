import 'package:flutter/material.dart';
import 'package:login_teste/detalhe_aluno.dart';

class AlunoCard extends StatelessWidget {
  //Dados que o card receberá
  final String nome;
  final String email;
  final String curso;

  const AlunoCard({
    super.key,
    required this.nome,
    required this.email,
    required this.curso,
  });


  @override
  Widget build(BuildContext context) {
    return Card(
      //Sombra do card
      elevation: 10,

      //Espaço entre um card e o outro
      margin: const EdgeInsets.only(bottom: 14),

      child: ListTile(
        //Avatar à esquerda
        leading: CircleAvatar(
          backgroundColor: Colors.black,

          child: Icon(
            Icons.person,
            color: Colors.white,
          ),
        ),

        //Nome do aluno
        title: Text(
          nome,
          style: TextStyle(
            fontWeight: FontWeight.bold
          ),
        ),
        //Curso e turma
        subtitle: Text(
          "$email\n$curso"
        ),

        //Permite usar mais de uma linha no subtitulo
        isThreeLine: true,

        //Ícone à direita
        trailing: Icon(
          Icons.arrow_forward_ios
        ),

        //Ao tocar no card, abre a tela de detalhes (detalhe_aluno.dart)
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => DetalheAluno(nome: nome, email: email, curso: curso,)
              ),
          );
        },
      ),
    );
  }
}