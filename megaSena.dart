import 'dart:math';

void main() {
  Map<int, List<int>> jogosMegaSena = {};
  final random = Random();

  for (int qtdNumeros = 6; qtdNumeros <= 15; qtdNumeros++) {
    Set<int> volante = {};

    while (volante.length < qtdNumeros) {
      volante.add(random.nextInt(60) + 1);
    }

    List<int> volanteOrdenado = volante.toList()..sort();
    jogosMegaSena[qtdNumeros] = volanteOrdenado;
  }

  print('--- Volantes da Mega-Sena ---');
  
  jogosMegaSena.forEach((quantidade, numeros) {
    String numerosFormatados = numeros
        .map((n) => n.toString().padLeft(2, '0'))
        .join(' - ');
        
    String qtdFormatada = quantidade.toString().padLeft(2, ' ');
    
    print('Aposta de $qtdFormatada números: [ $numerosFormatados ]');
  });
}