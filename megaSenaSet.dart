import 'dart:io';

void main() {
  // Criando os números de 1 a 60
  Set<int> megaSenaSet = {};

  for (int i = 1; i < 61; i++) {
    megaSenaSet.add(i);
  }

  print("Bem-vindo às apostas da Mega-Sena!");
  print("Digite o volante (6 a 15):");

  String? input = stdin.readLineSync();

  // Validação da entrada
  if (input == null || int.tryParse(input) == null) {
    print("Entrada inválida.");
    return;
  }

  int volanteSelecionado = int.parse(input);

  // Validação do volante
  if (volanteSelecionado < 6 || volanteSelecionado > 15) {
    print("Volante inválido. Escolha um número entre 6 e 15.");
    return;
  }

  // Converter para lista e embaralhar
  List<int> numeros = megaSenaSet.toList();
  numeros.shuffle();

  // Sortear os números
  List<int> resultado = numeros.take(volanteSelecionado).toList();

  // Ordenar (igual jogo real)
  resultado.sort();

  // Exibir resultado
  print("\nSua aposta foi:");
  print(resultado.join(', '));
}