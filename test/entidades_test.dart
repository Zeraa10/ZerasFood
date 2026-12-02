import 'package:flutter_test/flutter_test.dart';
import 'package:zerasfood/features/categoria/domain/entities/categoria.dart';
import 'package:zerasfood/features/gasto/domain/entities/gasto.dart';
import 'package:zerasfood/features/ingreso/domain/entities/ingreso.dart';

/// Pruebas de las entidades: lo que se guarda (toMap) debe poder leerse
/// de vuelta (fromMap) sin perder datos, tanto en SQLite como en Firestore.
void main() {
  final fecha = DateTime(2025, 11, 15, 19, 30);

  group('Ingreso', () {
    test('ida y vuelta por mapa conserva todos los campos', () {
      final original = Ingreso(
        id: 'abc',
        monto: 12000,
        descripcion: 'Hamburguesa',
        fecha: fecha,
        metodoPago: 'Nequi',
        usuarioId: 1,
        categoriaId: 'cat-1',
        cantidad: 3,
      );

      final copia = Ingreso.fromMap(original.toMap());

      expect(copia.id, 'abc');
      expect(copia.monto, 12000);
      expect(copia.descripcion, 'Hamburguesa');
      expect(copia.fecha, fecha);
      expect(copia.metodoPago, 'Nequi');
      expect(copia.usuarioId, 1);
      expect(copia.categoriaId, 'cat-1');
      expect(copia.cantidad, 3);
    });

    test('valores por defecto cuando faltan datos', () {
      final ingreso = Ingreso.fromMap({'fecha': fecha.toIso8601String()});
      expect(ingreso.monto, 0.0);
      expect(ingreso.cantidad, 1);
      expect(ingreso.usuarioId, 0);
    });

    test('acepta montos enteros guardados por SQLite', () {
      final ingreso = Ingreso.fromMap({
        'monto': 8000,
        'fecha': fecha.toIso8601String(),
        'usuario_id': 2,
      });
      expect(ingreso.monto, isA<double>());
      expect(ingreso.monto, 8000.0);
    });
  });

  group('Gasto', () {
    test('ida y vuelta por mapa conserva todos los campos', () {
      final original = Gasto(
        id: 'g1',
        monto: 45000.5,
        descripcion: 'Pan de hamburguesa',
        fecha: fecha,
        usuarioId: 1,
        categoriaId: 4,
      );

      final copia = Gasto.fromMap(original.toMap());

      expect(copia.id, 'g1');
      expect(copia.monto, 45000.5);
      expect(copia.descripcion, 'Pan de hamburguesa');
      expect(copia.fecha, fecha);
      expect(copia.usuarioId, 1);
      expect(copia.categoriaId, 4);
    });

    test('la fecha se guarda en formato ISO 8601', () {
      final gasto = Gasto(monto: 1, fecha: fecha, usuarioId: 1);
      expect(gasto.toMap()['fecha'], '2025-11-15T19:30:00.000');
    });
  });

  group('Categoria', () {
    test('conserva el id de Firestore para sincronizar', () {
      final original = Categoria(id: 7, nombre: 'Bebidas', tipo: 'ingreso', firestoreId: 'fs-7');
      final copia = Categoria.fromMap(original.toMap());
      expect(copia.id, 7);
      expect(copia.nombre, 'Bebidas');
      expect(copia.tipo, 'ingreso');
      expect(copia.firestoreId, 'fs-7');
    });
  });
}
