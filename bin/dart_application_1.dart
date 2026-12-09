import 'dart:io';
import 'package:dart_application_1/lista_00.dart';
import 'package:dart_application_1/lista_01.dart';
import 'package:dart_application_1/lista_02.dart';

void main() {
  while (true) {
    stdout.writeln('\n====================================');
    stdout.writeln('   RESOLUCIÓN DE EJERCICIOS DART');
    stdout.writeln('====================================');
    stdout.writeln('1. Lista 00 (Ejercicios 3, 6, 9, 12)');
    stdout.writeln('2. Lista 01 (Ejercicios 3, 6, 9)');
    stdout.writeln('3. Lista 02 (Ejercicios 3, 6, 9)');
    stdout.writeln('0. Salir');
    stdout.write('Seleccione una opción: ');

    final opcion = stdin.readLineSync()?.trim();

    switch (opcion) {
      case '1':
        menuLista00();
      case '2':
        menuLista01();
      case '3':
        menuLista02();
      case '0':
        stdout.writeln('Programa finalizado.');
        return;
      default:
        stdout.writeln('Opción inválida. Ingrese 1, 2, 3 o 0.');
    }
  }
}