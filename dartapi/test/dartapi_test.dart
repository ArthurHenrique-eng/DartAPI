import 'package:dartapi/dartapi.dart';
import 'package:test/test.dart';

void main() {
  test('soma dois números', () {
    expect(somar(2, 3), 5);
  });

  test('subtrai dois números', () {
    expect(subtrair(5, 3), 2);
  });

  test('multiplica dois números', () {
    expect(multiplicar(4, 3), 12);
  });

  test('divide dois números', () {
    expect(dividir(10, 2), 5);
  });
}
