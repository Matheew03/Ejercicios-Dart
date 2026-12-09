import 'dart:io';
import 'dart:math';

void menuLista00() {
  while (true) {
    stdout.writeln('\n--- LISTA 00 (Múltiplos de 3) ---');
    stdout.writeln('3. Raíces de ecuación de segundo grado');
    stdout.writeln('6. Determinar si un número es primo');
    stdout.writeln('9. Elegibilidad para descuento del 10%');
    stdout.writeln('12. Elegibilidad para entrevista de trabajo');
    stdout.writeln('0. Volver al menú principal');
    stdout.write('Seleccione un ejercicio: ');

    final opcion = stdin.readLineSync()?.trim();

    switch (opcion) {
      case '3':
        ejercicio03();
      case '6':
        ejercicio06();
      case '9':
        ejercicio09();
      case '12':
        ejercicio12();
      case '0':
        return;
      default:
        stdout.writeln('Opción no válida. Intente de nuevo.');
    }
  }
}

double _leerDouble(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    final valor = double.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (valor != null) return valor;
    stdout.writeln('Entrada inválida. Ingrese un número válido.');
  }
}

int _leerInt(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    final valor = int.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (valor != null) return valor;
    stdout.writeln('Entrada inválida. Ingrese un número entero.');
  }
}

// 3. Raíces de una ecuación de segundo grado: ax^2 + bx + c = 0
void ejercicio03() {
  stdout.writeln('\n[Lista 00 - Ejercicio 3: Ecuación de segundo grado]');
  final a = _leerDouble('Ingrese el coeficiente a: ');
  final b = _leerDouble('Ingrese el coeficiente b: ');
  final c = _leerDouble('Ingrese el coeficiente c: ');

  if (a == 0) {
    stdout.writeln('El coeficiente "a" no puede ser 0 en una ecuación cuadrática.');
    return;
  }

  final discriminante = pow(b, 2) - 4 * a * c;

  if (discriminante > 0) {
    final x1 = (-b + sqrt(discriminante)) / (2 * a);
    final x2 = (-b - sqrt(discriminante)) / (2 * a);
    stdout.writeln('Dos raíces reales distintas:');
    stdout.writeln('x1 = ${x1.toStringAsFixed(4)}');
    stdout.writeln('x2 = ${x2.toStringAsFixed(4)}');
  } else if (discriminante == 0) {
    final x = -b / (2 * a);
    stdout.writeln('Una única raíz real doble:');
    stdout.writeln('x = ${x.toStringAsFixed(4)}');
  } else {
    final parteReal = -b / (2 * a);
    final parteImaginaria = sqrt(-discriminante) / (2 * a);
    stdout.writeln('No tiene raíces reales (raíces complejas):');
    stdout.writeln(
      'x1 = ${parteReal.toStringAsFixed(4)} + ${parteImaginaria.toStringAsFixed(4)}i',
    );
    stdout.writeln(
      'x2 = ${parteReal.toStringAsFixed(4)} - ${parteImaginaria.toStringAsFixed(4)}i',
    );
  }
}

bool _esPrimo(int numero) {
  if (numero <= 1) return false;
  for (int i = 2; i * i <= numero; i++) {
    if (numero % i == 0) return false;
  }
  return true;
}

// 6. Determinar si un número dado es primo o no
void ejercicio06() {
  stdout.writeln('\n[Lista 00 - Ejercicio 6: Número primo]');
  final numero = _leerInt('Ingrese un número entero: ');

  final resultado = _esPrimo(numero)
      ? 'El número $numero ES primo.'
      : 'El número $numero NO es primo.';
  stdout.writeln(resultado);
}

// 9. Descuento del 10% (> 60 años o < 18 años, y precio > 100)
void ejercicio09() {
  stdout.writeln('\n[Lista 00 - Ejercicio 9: Descuento en compra]');
  final edad = _leerInt('Ingrese su edad: ');
  final precio = _leerDouble('Ingrese el precio del producto (\$): ');

  if ((edad > 60 || edad < 18) && precio > 100) {
    stdout.writeln('Tiene descuento del 10%');
  } else {
    stdout.writeln('No aplica para el descuento');
  }
}

// 12. Aspirante apto para entrevista (entre 25 y 35 años, y >= 3 años de experiencia)
void ejercicio12() {
  stdout.writeln('\n[Lista 00 - Ejercicio 12: Evaluación para entrevista]');
  final edad = _leerInt('Ingrese la edad del aspirante: ');
  final experiencia = _leerInt('Ingrese los años de experiencia laboral: ');

  if ((edad >= 25 && edad <= 35) && experiencia >= 3) {
    stdout.writeln('El aspirante puede ser seleccionado para una entrevista');
  } else {
    stdout.writeln(
      'Lo siento, el aspirante no cumple con los requisitos para la entrevista',
    );
  }
}