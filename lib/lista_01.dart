import 'dart:io';

void menuLista01() {
  while (true) {
    stdout.writeln('\n--- LISTA 01 (Múltiplos de 3) ---');
    stdout.writeln('3. Cálculo de salario según edad y profesión');
    stdout.writeln('6. Factorial de 20 (producto de los primeros 20 naturales)');
    stdout.writeln('9. Suma de cubos de los primeros 20 números naturales');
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
      case '0':
        return;
      default:
        stdout.writeln('Opción no válida. Intente de nuevo.');
    }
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

// 3. Salario base por edad + bono porcentual por profesión
void ejercicio03() {
  stdout.writeln('\n[Lista 01 - Ejercicio 3: Cálculo de salario]');
  final edad = _leerInt('Ingrese su edad: ');
  stdout.write('Ingrese su profesión (médico, abogado, u otra): ');
  final profesion = (stdin.readLineSync() ?? '').trim().toLowerCase();

  final double salarioBase = switch (edad) {
    < 30 => 1200,
    <= 50 => 1800,
    _ => 2200,
  };

  final double porcentajeBono = switch (profesion) {
    'médico' || 'medico' => 0.10,
    'abogado' => 0.05,
    _ => 0.0,
  };

  final bono = salarioBase * porcentajeBono;
  final salarioTotal = salarioBase + bono;

  stdout.writeln('Salario base: \$${salarioBase.toStringAsFixed(2)}');
  stdout.writeln('Bono aplicado: \$${bono.toStringAsFixed(2)}');
  stdout.writeln('Salario total: \$${salarioTotal.toStringAsFixed(2)}');
}

// 6. Producto de los primeros 20 números naturales (20!)
void ejercicio06() {
  stdout.writeln('\n[Lista 01 - Ejercicio 6: Factorial de 20]');
  int factorial = 1;
  for (int i = 1; i <= 20; i++) {
    factorial *= i;
  }
  stdout.writeln(
    'El producto de los primeros 20 números naturales (20!) es: $factorial',
  );
}

// 9. Suma de los cubos de los primeros 20 números naturales
void ejercicio09() {
  stdout.writeln('\n[Lista 01 - Ejercicio 9: Suma de cubos (1 al 20)]');
  int sumaCubos = 0;
  for (int i = 1; i <= 20; i++) {
    sumaCubos += i * i * i;
  }
  stdout.writeln(
    'La suma de los cubos de los primeros 20 números naturales es: $sumaCubos',
  );
}