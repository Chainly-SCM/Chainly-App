import 'package:flutter_test/flutter_test.dart';
import 'package:chainly/feature/scanner/data/repos/orders_repository.dart';
import 'package:chainly/feature/scanner/data/models/order_status_model.dart';
import 'package:chainly/feature/scanner/data/models/create_order_tracking_request.dart';
import 'package:chainly/feature/scanner/data/models/create_order_tracking_response.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:dio/dio.dart';

// Simple mock for testing
class MockApiService implements ApiService {
  dynamic _mockResponse;
  DioException? _mockException;

  void setMockResponse(dynamic response) {
    _mockResponse = response;
    _mockException = null;
  }

  void setMockException(DioException exception) {
    _mockException = exception;
    _mockResponse = null;
  }

  @override
  Future<Response<dynamic>> get(
    String path, {
    bool forcePlain = false,
    Options? options,
    Map<String, dynamic>? queryParameters,
  }) async {
    if (_mockException != null) throw _mockException!;

    return Response(
      data: _mockResponse,
      statusCode: 200,
      requestOptions: RequestOptions(path: path),
    );
  }

  @override
  Future<Response<dynamic>> post(
    String path, {
    dynamic data,
    Options? options,
  }) async {
    if (_mockException != null) throw _mockException!;

    return Response(
      data: _mockResponse,
      statusCode: 200,
      requestOptions: RequestOptions(path: path),
    );
  }

  // Implementing all other required methods with minimal functionality
  @override
  Dio get dio => throw UnimplementedError();

  @override
  Future<Response> delete(String path, {Map<String, dynamic>? data}) =>
      throw UnimplementedError();

  @override
  Future<Response> patch(String path, {data}) => throw UnimplementedError();

  @override
  Future<Response> put(String path, {data}) => throw UnimplementedError();

  @override
  Future<Response> postFormData(String endpoint, {FormData? data}) {
    throw UnimplementedError();
  }
}

void main() {
  group('ScannerRepository Tests', () {
    late ScannerRepository repository;
    late MockApiService mockApiService;

    setUp(() {
      mockApiService = MockApiService();
      repository = ScannerRepository(mockApiService);
    });

    group('getStatuses', () {
      test('returns list of OrderStatus when API call succeeds', () async {
        // Arrange
        final mockResponse = [
          {'id': 1, 'name': 'Pending'},
          {'id': 2, 'name': 'In Progress'},
          {'id': 3, 'name': 'Completed'},
        ];
        mockApiService.setMockResponse(mockResponse);

        // Act
        final result = await repository.getStatuses();

        // Assert
        expect(result, isA<List<OrderStatus>>());
        expect(result.length, equals(3));
        expect(result[0].id, equals(1));
        expect(result[0].name, equals('Pending'));
        expect(result[1].id, equals(2));
        expect(result[1].name, equals('In Progress'));
        expect(result[2].id, equals(3));
        expect(result[2].name, equals('Completed'));
      });

      test('returns empty list when API returns empty array', () async {
        // Arrange
        mockApiService.setMockResponse([]);

        // Act
        final result = await repository.getStatuses();

        // Assert
        expect(result, isA<List<OrderStatus>>());
        expect(result, isEmpty);
      });

      test('throws exception when API call fails', () async {
        // Arrange
        final mockException = DioException(
          requestOptions: RequestOptions(path: '/test'),
          response: Response(
            data: {'message': 'Network error'},
            statusCode: 500,
            requestOptions: RequestOptions(path: '/test'),
          ),
        );
        mockApiService.setMockException(mockException);

        // Act & Assert
        expect(() => repository.getStatuses(), throwsA(isA<Exception>()));
      });
    });

    group('createOrderTracking', () {
      final testRequest = CreateOrderTrackingRequest(
        orderId: 123,
        latitude: 40.7128,
        longitude: -74.0060,
        status: 1,
        notes: 'Test order',
      );

      test(
        'returns success response when API call succeeds with JSON',
        () async {
          // Arrange
          final mockResponse = {
            'message': 'Order tracking created successfully',
          };
          mockApiService.setMockResponse(mockResponse);

          // Act
          final result = await repository.createOrderTracking(testRequest);

          // Assert
          expect(result, isA<CreateOrderTrackingResponse>());
          expect(result.message, equals('Order tracking created successfully'));
        },
      );

      test(
        'returns success response when API call succeeds with string',
        () async {
          // Arrange
          mockApiService.setMockResponse('Success message');

          // Act
          final result = await repository.createOrderTracking(testRequest);

          // Assert
          expect(result, isA<CreateOrderTrackingResponse>());
          expect(result.message, equals('Success message'));
        },
      );

      test('throws exception when API call fails', () async {
        // Arrange
        final mockException = DioException(
          requestOptions: RequestOptions(path: '/test'),
          response: Response(
            data: {'message': 'Failed to create order'},
            statusCode: 400,
            requestOptions: RequestOptions(path: '/test'),
          ),
        );
        mockApiService.setMockException(mockException);

        // Act & Assert
        expect(
          () => repository.createOrderTracking(testRequest),
          throwsA(isA<Exception>()),
        );
      });
    });

    group('error handling', () {
      test('handles DioException with custom message', () async {
        // Arrange
        final mockException = DioException(
          requestOptions: RequestOptions(path: '/test'),
          response: Response(
            data: {'message': 'Custom error message'},
            statusCode: 400,
            requestOptions: RequestOptions(path: '/test'),
          ),
        );
        mockApiService.setMockException(mockException);

        // Act & Assert
        try {
          await repository.getStatuses();
          fail('Expected exception was not thrown');
        } catch (e) {
          expect(e.toString(), contains('Custom error message'));
        }
      });

      test('handles DioException without response', () async {
        // Arrange
        final mockException = DioException(
          requestOptions: RequestOptions(path: '/test'),
          type: DioExceptionType.connectionTimeout,
        );
        mockApiService.setMockException(mockException);

        // Act & Assert
        try {
          await repository.getStatuses();
          fail('Expected exception was not thrown');
        } catch (e) {
          expect(e.toString(), contains('Failed to fetch statuses'));
        }
      });
    });
  });
}
