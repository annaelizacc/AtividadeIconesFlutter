// Importa o Flutter.
// É como pegar a caixa de ferramentas principal.
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

// Importa a tela principal que criamos.
// Estamos dizendo:
// "Ei Flutter, use a tela_home.dart também."
import 'pages/tela_home.dart';


// Função principal.
// Todo app Flutter começa aqui.
void main() {

  // runApp é o comando que fala:
  // "Pode iniciar o aplicativo!"
  runApp(const MeuApp());
}


// Criamos uma classe chamada MeuApp.
// Ela representa o aplicativo inteiro.
class MeuApp extends StatelessWidget {

  // Construtor da classe.
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {

    // MaterialApp é a estrutura principal do app.
    // Ele adiciona tema, navegação e aparência Android/iOS.
    return MaterialApp(

      // Remove aquela faixa vermelha de DEBUG.
      debugShowCheckedModeBanner: false,

      // Nome do aplicativo.
      title: 'Meu App de Ícones',

      // ThemeData serve para personalizar o app inteiro.
      // Tipo definir "a personalidade" visual do aplicativo.
      theme: ThemeData(

        // Cor principal do aplicativo.
        primarySwatch: Colors.purple,

        // Faz o visual seguir Material Design 3.
        useMaterial3: true,
      ),

      // Home define qual tela será aberta primeiro.
      home: const TelaHome(),
    );
  }
}
