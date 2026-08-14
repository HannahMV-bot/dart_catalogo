import 'dart:io';

void main() {
  List<Map<String, dynamic>> productos = [];

  bool continuar = true;

  while (continuar) {
    print('\n===== CATÁLOGO DE PRODUCTOS =====');
    print('1. Agregar producto');
    print('2. Listar productos');
    print('3. Actualizar producto');
    print('4. Eliminar producto');
    print('5. Salir');
    print('=================================');

    stdout.write('Seleccione una opción: ');
    String? opcion = stdin.readLineSync();

    switch (opcion) {
      case '1':
        print('\n--- AGREGAR PRODUCTO ---');

        stdout.write('Nombre del producto: ');
        String? nombre = stdin.readLineSync();

        stdout.write('Precio: ');
        double? precio = double.tryParse(stdin.readLineSync() ?? '');

        stdout.write('Cantidad disponible: ');
        int? cantidad = int.tryParse(stdin.readLineSync() ?? '');

        if (nombre != null &&
            nombre.trim().isNotEmpty &&
            precio != null &&
            cantidad != null &&
            precio >= 0 &&
            cantidad >= 0) {
          productos.add({
            'nombre': nombre.trim(),
            'precio': precio,
            'cantidad': cantidad,
          });

          print('Producto agregado correctamente.');
        } else {
          print('Error: datos inválidos.');
        }
        break;

      case '2':
        print('\n--- LISTAR PRODUCTOS ---');

        if (productos.isEmpty) {
          print('No hay productos registrados.');
        } else {
          for (int i = 0; i < productos.length; i++) {
            print('\nProducto ${i + 1}');
            print('Nombre: ${productos[i]['nombre']}');
            print('Precio: \$${productos[i]['precio']}');
            print('Cantidad disponible: ${productos[i]['cantidad']}');
            print('-----------------------------');
          }
        }
        break;

      case '3':
        print('\n--- ACTUALIZAR PRODUCTO ---');
        print('Funcionalidad pendiente.');
        break;

      case '4':
        print('\n--- ELIMINAR PRODUCTO ---');
        print('Funcionalidad pendiente.');
        break;

      case '5':
        continuar = false;
        print('Programa finalizado.');
        break;

      default:
        print('Opción inválida. Seleccione una opción del 1 al 5.');
    }
  }
}