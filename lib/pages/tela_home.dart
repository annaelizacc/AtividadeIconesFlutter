import 'package:flutter/material.dart';


// Importa nosso card reutilizável.
import '../widgets/card_icone.dart';


// StatefulWidget porque a mensagem muda.
class TelaHome extends StatefulWidget {

  const TelaHome({super.key});

  @override
  State<TelaHome> createState() => _TelaHomeState();
}


// Classe de controle da tela.
class _TelaHomeState extends State<TelaHome> {

  // Variável que guarda a mensagem.
  String mensagem = 'Clique em um botão';


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // Barra superior.
      appBar: AppBar(
        title: const Text('Meu App de Ícones'),
      ),

      // Corpo da tela.
      body: SingleChildScrollView(

        child: Column(

          children: [

            const SizedBox(height: 20),

            // Texto da mensagem.
            Text(
              mensagem,

              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // CARD 1
            CardIcone(
              icone: Icons.person,
              titulo: 'Perfil',
              descricao: 'Veja suas informações pessoais.',
              textoBotao: 'Abrir',
              cor: Colors.blue,

              aoClicar: () {

                // setState atualiza a tela.
                setState(() {
                  mensagem = 'Você clicou em Perfil';
                });
              },
            ),

            // CARD 2
            CardIcone(
              icone: Icons.settings,
              titulo: 'Configurações',
              descricao: 'Altere opções do aplicativo.',
              textoBotao: 'Abrir',
              cor: Colors.green,

              aoClicar: () {

                setState(() {
                  mensagem = 'Você clicou em Configurações';
                });
              },
            ),

            // CARD 3
            CardIcone(
              icone: Icons.favorite,
              titulo: 'Favoritos',
              descricao: 'Veja seus itens favoritos.',
              textoBotao: 'Abrir',
              cor: Colors.red,

              aoClicar: () {

                setState(() {
                  mensagem = 'Você clicou em Favoritos';
                });
              },
            ),

            // CARD 4
            CardIcone(
              icone: Icons.message,
              titulo: 'Mensagens',
              descricao: 'Confira suas mensagens.',
              textoBotao: 'Abrir',
              cor: Colors.orange,

              aoClicar: () {

                setState(() {
                  mensagem = 'Você clicou em Mensagens';
                });
              },
            ),

            const SizedBox(height: 30),

            // Nome do aluno
            const Text(
              'Desenvolvido por Anna Eliza',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),

      // Botão flutuante (desafio extra)
      floatingActionButton: FloatingActionButton(

        onPressed: () {

          setState(() {
            mensagem = 'Você clicou no botão flutuante!';
          });
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}
