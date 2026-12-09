import 'dart:io';

void menuLista02() {
  while (true) {
    stdout.writeln('\n--- LISTA 02 (Múltiplos de 3) ---');
    stdout.writeln('3. Ordenar arreglo de números de menor a mayor');
    stdout.writeln('6. Filtrar empleados por salario umbral y departamento');
    stdout.writeln('9. Productos agotados o bajo umbral en inventario');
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

// 3. Función que toma un arreglo y devuelve un nuevo arreglo ordenado de menor a mayor
List<double> _ordenarDeMenorAMayor(List<double> numeros) =>
    List<double>.of(numeros)..sort((a, b) => a.compareTo(b));

void ejercicio03() {
  stdout.writeln('\n[Lista 02 - Ejercicio 3: Ordenar arreglo]');
  stdout.write(
    'Ingrese los números separados por coma (ej. 15, 3, 9, 1, 22): ',
  );
  final entrada = stdin.readLineSync() ?? '';

  final numeros = entrada
      .split(',')
      .map((e) => double.tryParse(e.trim()))
      .whereType<double>()
      .toList();

  if (numeros.isEmpty) {
    stdout.writeln('No se ingresaron números válidos.');
    return;
  }

  final ordenados = _ordenarDeMenorAMayor(numeros);
  stdout.writeln('Arreglo original: $numeros');
  stdout.writeln('Arreglo ordenado: $ordenados');
}

// 6. Empleados con salario inferior a un umbral y de un departamento específico
void ejercicio06() {
  stdout.writeln('\n[Lista 02 - Ejercicio 6: Empleados por salario y departamento]');
  const empleados = [
    {'nombre': 'Ana Torres', 'cargo': 'Analista', 'salario': 1400.0, 'departamento': 'TI'},
    {'nombre': 'Carlos Ruiz', 'cargo': 'Desarrollador', 'salario': 2100.0, 'departamento': 'TI'},
    {'nombre': 'María López', 'cargo': 'Asistente', 'salario': 950.0, 'departamento': 'Ventas'},
    {'nombre': 'Luis Gómez', 'cargo': 'Ejecutivo', 'salario': 1300.0, 'departamento': 'Ventas'},
    {'nombre': 'Sofía Vega', 'cargo': 'Contadora', 'salario': 1600.0, 'departamento': 'Finanzas'},
  ];

  stdout.writeln('Departamentos disponibles: TI, Ventas, Finanzas');
  stdout.write('Ingrese el departamento a consultar: ');
  final deptoBuscado = (stdin.readLineSync() ?? '').trim().toLowerCase();
  final umbral = _leerDouble('Ingrese el salario umbral (\$): ');

  final filtrados = empleados.where((emp) {
    final depto = (emp['departamento'] as String).toLowerCase();
    final salario = emp['salario'] as double;
    return depto == deptoBuscado && salario < umbral;
  }).toList();

  if (filtrados.isEmpty) {
    stdout.writeln(
      'No se encontraron empleados en "$deptoBuscado" con salario menor a \$$umbral.',
    );
  } else {
    stdout.writeln('\nEmpleados encontrados:');
    for (final emp in filtrados) {
      stdout.writeln(
        '- ${emp['nombre']} | Cargo: ${emp['cargo']} | Salario: \$${emp['salario']}',
      );
    }
  }
}

// 9. Productos agotados o por debajo de un umbral en al menos una talla
void ejercicio09() {
  stdout.writeln('\n[Lista 02 - Ejercicio 9: Inventario tienda de moda]');
  const inventario = [
    {
      'nombre': 'Camiseta Básica',
      'marca': 'Zara',
      'precio': 19.99,
      'tallas': <String, int>{'S': 5, 'M': 0, 'L': 8},
    },
    {
      'nombre': 'Pantalón Cargo',
      'marca': 'Pull&Bear',
      'precio': 39.50,
      'tallas': <String, int>{'S': 4, 'M': 6, 'L': 3},
    },
    {
      'nombre': 'Chaqueta Denim',
      'marca': "Levi's",
      'precio': 75.00,
      'tallas': <String, int>{'S': 1, 'M': 2, 'L': 5},
    },
  ];

  final umbral = _leerInt('Ingrese el umbral mínimo de stock por talla: ');
  stdout.writeln(
    '\nProductos agotados (0) o con stock menor a $umbral en alguna talla:',
  );

  var huboResultados = false;
  for (final producto in inventario) {
    final tallas = producto['tallas'] as Map<String, int>;
    final tallasCriticas = tallas.entries
        .where((entry) => entry.value == 0 || entry.value < umbral)
        .map((entry) => '${entry.key}: ${entry.value} uds')
        .toList();

    if (tallasCriticas.isNotEmpty) {
      huboResultados = true;
      stdout.writeln(
        '- ${producto['nombre']} (${producto['marca']}) - \$${producto['precio']} '
        '-> Alertas: ${tallasCriticas.join(', ')}',
      );
    }
  }

  if (!huboResultados) {
    stdout.writeln('Todos los productos superan el umbral en todas sus tallas.');
  }
}