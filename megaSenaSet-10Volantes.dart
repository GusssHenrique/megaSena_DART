import 'dart:math';

void main() {
  Set<int> megaSenaSet = {};

  for (int i = 1; i <= 60; i++) {
    megaSenaSet.add(i);
  }

  Map<String, List<int>> volantes = {};
  Random random = Random();

  for (int i = 6; i <= 15; i++) {
    List<int> numeros = megaSenaSet.toList();
    numeros.shuffle(random);

    List<int> resultado = numeros.take(i).toList();
    resultado.sort();

    volantes['Volante $i'] = resultado;
  }

  // Imprimir todos os volantes
  volantes.forEach((chave, valor) {
    print("$chave: ${valor.join(', ')}");
  });
}