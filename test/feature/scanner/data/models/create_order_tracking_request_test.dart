import 'package:flutter_test/flutter_test.dart';
import 'package:chainly/feature/Scanner/data/models/create_order_tracking_request.dart';

void main() {
  group('CreateOrderTrackingRequest Model Tests', () {
    test(
      'should create CreateOrderTrackingRequest with all required parameters',
      () {
        // Act
        final request = CreateOrderTrackingRequest(
          orderId: 123,
          latitude: 40.7128,
          longitude: -74.0060,
          status: 1,
          notes: 'Test notes',
        );

        // Assert
        expect(request.orderId, equals(123));
        expect(request.latitude, equals(40.7128));
        expect(request.longitude, equals(-74.0060));
        expect(request.status, equals(1));
        expect(request.notes, equals('Test notes'));
      },
    );

    test('should convert to JSON correctly', () {
      // Arrange
      final request = CreateOrderTrackingRequest(
        orderId: 456,
        latitude: 37.7749,
        longitude: -122.4194,
        status: 2,
        notes: 'Order delivered successfully',
      );

      // Act
      final json = request.toJson();

      // Assert
      expect(json, isA<Map<String, dynamic>>());
      expect(json['orderId'], equals(456));
      expect(json['latitude'], equals(37.7749));
      expect(json['longitude'], equals(-122.4194));
      expect(json['status'], equals(2));
      expect(json['notes'], equals('Order delivered successfully'));
    });

    test('should handle empty notes in JSON conversion', () {
      // Arrange
      final request = CreateOrderTrackingRequest(
        orderId: 789,
        latitude: 51.5074,
        longitude: -0.1278,
        status: 3,
        notes: '',
      );

      // Act
      final json = request.toJson();

      // Assert
      expect(json['notes'], equals(''));
      expect(json.containsKey('notes'), isTrue);
    });

    test('should handle negative coordinates', () {
      // Arrange
      final request = CreateOrderTrackingRequest(
        orderId: 999,
        latitude: -33.8688,
        longitude: 151.2093,
        status: 1,
        notes: 'Sydney location',
      );

      // Act
      final json = request.toJson();

      // Assert
      expect(json['latitude'], equals(-33.8688));
      expect(json['longitude'], equals(151.2093));
    });

    test('should handle different status values', () {
      // Arrange
      final testCases = [
        {'orderId': 1, 'status': 0},
        {'orderId': 2, 'status': 1},
        {'orderId': 3, 'status': 5},
        {'orderId': 4, 'status': 99},
      ];

      for (final testCase in testCases) {
        // Act
        final request = CreateOrderTrackingRequest(
          orderId: testCase['orderId'] as int,
          latitude: 0.0,
          longitude: 0.0,
          status: testCase['status'] as int,
          notes: 'Test',
        );

        final json = request.toJson();

        // Assert
        expect(json['orderId'], equals(testCase['orderId']));
        expect(json['status'], equals(testCase['status']));
      }
    });

    test('should preserve precision of coordinates', () {
      // Arrange
      final request = CreateOrderTrackingRequest(
        orderId: 555,
        latitude: 40.712775843,
        longitude: -74.005973635,
        status: 1,
        notes: 'Precise location',
      );

      // Act
      final json = request.toJson();

      // Assert
      expect(json['latitude'], equals(40.712775843));
      expect(json['longitude'], equals(-74.005973635));
    });

    test('should include all required fields in JSON', () {
      // Arrange
      final request = CreateOrderTrackingRequest(
        orderId: 111,
        latitude: 1.0,
        longitude: 2.0,
        status: 1,
        notes: 'Complete',
      );

      // Act
      final json = request.toJson();

      // Assert
      expect(
        json.keys,
        containsAll(['orderId', 'latitude', 'longitude', 'status', 'notes']),
      );
      expect(json.keys.length, equals(5));
    });
  });
}
