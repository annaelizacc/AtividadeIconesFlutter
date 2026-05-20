import 'package:flutter/material.dart';



// StatelessWidget porque o card sozinho não muda.
// Ele apenas mostra informações.
class CardIcone extends StatelessWidget {

  // Variáveis que o card vai receber.
  // Elas deixam o widget reutilizável.

  final IconData icone;
  final String titulo;
  final String descricao;
  final String textoBotao;
  final Color cor;

  // VoidCallback significa:
  // "uma função que será executada quando clicar"
  final VoidCallback aoClicar;


  // Construtor do widget.
  const CardIcone({
    super.key,
    required this.icone,
    required this.titulo,
    required this.descricao,
    required this.textoBotao,
    required this.cor,
    required this.aoClicar,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      // Espaço interno.
      padding: const EdgeInsets.all(16),

      // Espaço externo.
      margin: const EdgeInsets.all(10),

      decoration: BoxDecoration(

        // Cor de fundo.
        color: cor.withOpacity(0.2),

        // Bordas arredondadas.
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(

        children: [

          // Ícone do card.
          Icon(
            icone,
            size: 50,
            color: cor,
          ),

          const SizedBox(width: 20),

          // Expanded faz o conteúdo ocupar o espaço restante.
          Expanded(
            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                // Título
                Text(
                  titulo,

                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                // Descrição
                Text(
                  descricao,
                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 10),

                // Botão
                ElevatedButton(

                  // Quando clicar.
                  onPressed: aoClicar,

                  // Personalização do botão.
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),

                  child: Text(textoBotao),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
