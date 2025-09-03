//joselaine e Emily


import 'dart:io';


void main() {
  // Lista de operações
  List<String> operacoes = ['+', '-', '*', '/'];


  print('=== CALCULADORA BÁSICA ===');


  try {
    // Entrada do primeiro número
    stdout.write('Digite o primeiro número: ');
    double num1 = double.parse(stdin.readLineSync()!);


    // Entrada do segundo número
    stdout.write('Digite o segundo número: ');
    double num2 = double.parse(stdin.readLineSync()!);


    // Mostrar opções de operação
    print('\nEscolha a operação:');
    for (int i = 0; i < operacoes.length; i++) {
      print('${i + 1}. ${operacoes[i]}');
    }


    stdout.write('Digite o número da operação: ');
    int escolha = int.parse(stdin.readLineSync()!);


    double resultado;


    // Controle de fluxo com switch
    switch (escolha) {
      case 1:
        resultado = num1 + num2;
        print('Resultado: $num1 + $num2 = $resultado');
        break;
      case 2:
        resultado = num1 - num2;
        print('Resultado: $num1 - $num2 = $resultado');
        break;
      case 3:
        resultado = num1 * num2;
        print('Resultado: $num1 * $num2 = $resultado');
        break;
      case 4:
        if (num2 == 0) {
          print('Erro: Divisão por zero não é permitida.');
        } else {
          resultado = num1 / num2;
          print('Resultado: $num1 / $num2 = $resultado');
        }
        break;
      default:
        print('Operação inválida.');
    }
  } catch (e) {
    print('Erro: Entrada inválida. Certifique-se de digitar números.');
  }


  print('=== Fim do programa ===');
}
