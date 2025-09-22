import 'package:flutter_test/flutter_test.dart';
import 'package:chainly/feature/Scanner/data/models/order_status_model.dart';
import 'package:chainly/feature/Scanner/data/models/create_order_tracking_request.dart';

void main() {
  group('Scanner Feature Integration Tests', () {
    test('should create complete order tracking workflow', () {
      // Arrange - Create order status
      final status = OrderStatus.fromJson({'id': 1, 'name': 'Pending'});

      // Act - Create order tracking request
      final request = CreateOrderTrackingRequest(
        orderId: 12345,
        latitude: 40.7128,
        longitude: -74.0060,
        status: status.id,
        notes: 'Order scanned at location',
      );

      // Convert to JSON for API
      final requestJson = request.toJson();

      // Assert - Verify complete workflow
      expect(status.id, equals(1));
      expect(status.name, equals('Pending'));
      expect(request.orderId, equals(12345));
      expect(request.status, equals(status.id));
      expect(requestJson['orderId'], equals(12345));
      expect(requestJson['status'], equals(1));
      expect(requestJson['notes'], equals('Order scanned at location'));
    });

    test('should handle multiple status types', () {
      // Arrange
      final statusTypes = [
        {'id': 1, 'name': 'Pending'},
        {'id': 2, 'name': 'In Progress'},
        {'id': 3, 'name': 'Completed'},
        {'id': 4, 'name': 'Cancelled'},
      ];

      // Act & Assert
      for (final statusData in statusTypes) {
        final status = OrderStatus.fromJson(statusData);
        final request = CreateOrderTrackingRequest(
          orderId: 999,
          latitude: 0.0,
          longitude: 0.0,
          status: status.id,
          notes: 'Status: ${status.name}',
        );

        expect(status.id, equals(statusData['id']));
        expect(status.name, equals(statusData['name']));
        expect(request.status, equals(status.id));
        expect(request.notes, contains(status.name));
      }
    });

    test('should validate required fields in order tracking', () {
      // Test that all required fields are present
      final request = CreateOrderTrackingRequest(
        orderId: 777,
        latitude: 51.5074,
        longitude: -0.1278,
        status: 2,
        notes: 'London location scan',
      );

      final json = request.toJson();

      // Assert all required fields are present
      expect(json.containsKey('orderId'), isTrue);
      expect(json.containsKey('latitude'), isTrue);
      expect(json.containsKey('longitude'), isTrue);
      expect(json.containsKey('status'), isTrue);
      expect(json.containsKey('notes'), isTrue);

      // Assert no extra fields
      expect(json.keys.length, equals(5));
    });

    group('Error Handling', () {
      test('should handle invalid status JSON gracefully', () {
        expect(
          () => OrderStatus.fromJson({'invalid': 'data'}),
          throwsA(isA<TypeError>()),
        );
      });

      test('should create request with edge case values', () {
        final request = CreateOrderTrackingRequest(
          orderId: 0, // Edge case: zero ID
          latitude: -90.0, // Edge case: South Pole
          longitude: 180.0, // Edge case: International Date Line
          status: 0, // Edge case: zero status
          notes: '', // Edge case: empty notes
        );

        final json = request.toJson();

        expect(json['orderId'], equals(0));
        expect(json['latitude'], equals(-90.0));
        expect(json['longitude'], equals(180.0));
        expect(json['status'], equals(0));
        expect(json['notes'], equals(''));
      });
    });
  });
}
