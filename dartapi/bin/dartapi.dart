import 'dart:io';

import 'package:dartapi/dartapi.dart';

void main() {
  while (true) {
    print('\nCalcDart API');
    print('1 - Somar');
    print('2 - Subtrair');
    print('3 - Multiplicar');
    print('4 - Dividir');
    print('0 - Sair');
    stdout.write('Escolha uma opção: ');

    final opcao = stdin.readLineSync();

    if (opcao == '0') {
      print('Calculadora encerrada.');
      break;
    }

    if (opcao != '1' && opcao != '2' && opcao != '3' && opcao != '4') {
      print('Está opção não existe. Tente novamente.');
      continue;
    }

    final primeiroNumero = lerNumero('Digite o seu primeiro número: ');
    final segundoNumero = lerNumero('Digite o seu segundo número: ');

    double resultado;

    switch (opcao) {
      case '1':
        resultado = somar(primeiroNumero, segundoNumero);
        break;
      case '2':
        resultado = subtrair(primeiroNumero, segundoNumero);
        break;
      case '3':
        resultado = multiplicar(primeiroNumero, segundoNumero);
        break;
      case '4':
        if (segundoNumero == 0) {
          print('Não é possível dividir por zero.');
          continue;
        }
        resultado = dividir(primeiroNumero, segundoNumero);
        break;
      default:
        continue;
    }

    print('Resultado: $resultado');
  }
}

double lerNumero(String mensagem) {
  while (true) {
    stdout.write(mensagem);
    final entrada = stdin.readLineSync();
    final numero = double.tryParse(entrada ?? '');

    if (numero != null) {
      return numero;
    }

    print('Digite um número cadastrado.');
  }
}
