import 'package:flutter_test/flutter_test.dart';
import 'package:chainly/feature/Scanner/data/models/order_status_model.dart';

void main() {
  group('OrderStatus Model Tests', () {
    test('should create OrderStatus from valid JSON', () {
      // Arrange
      final json = {'id': 1, 'name': 'Pending'};

      // Act
      final orderStatus = OrderStatus.fromJson(json);

      // Assert
      expect(orderStatus.id, equals(1));
      expect(orderStatus.name, equals('Pending'));
    });

    test('should create OrderStatus with required parameters', () {
      // Act
      final orderStatus = OrderStatus(id: 2, name: 'Completed');

      // Assert
      expect(orderStatus.id, equals(2));
      expect(orderStatus.name, equals('Completed'));
    });

    test('should handle different status names', () {
      // Arrange
      final testCases = [
        {'id': 1, 'name': 'Pending'},
        {'id': 2, 'name': 'In Progress'},
        {'id': 3, 'name': 'Completed'},
        {'id': 4, 'name': 'Cancelled'},
      ];

      for (final testCase in testCases) {
        // Act
        final orderStatus = OrderStatus.fromJson(testCase);

        // Assert
        expect(orderStatus.id, equals(testCase['id']));
        expect(orderStatus.name, equals(testCase['name']));
      }
    });

    test('should throw error when id is not provided in JSON', () {
      // Arrange
      final json = {'name': 'Pending'};

      // Act & Assert
      expect(() => OrderStatus.fromJson(json), throwsA(isA<TypeError>()));
    });

    test('should throw error when name is not provided in JSON', () {
      // Arrange
      final json = {'id': 1};

      // Act & Assert
      expect(() => OrderStatus.fromJson(json), throwsA(isA<TypeError>()));
    });

    test('should throw error when JSON is empty', () {
      // Arrange
      final json = <String, dynamic>{};

      // Act & Assert
      expect(() => OrderStatus.fromJson(json), throwsA(isA<TypeError>()));
    });
  });
}
