import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:chainly/feature/Scanner/logic/cubit/scanner_cubit.dart';
import 'package:chainly/feature/Scanner/logic/cubit/scanner_state.dart';
import 'package:chainly/feature/Scanner/data/repos/orders_repository.dart';
import 'package:chainly/feature/scanner/data/models/create_order_tracking_request.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:dio/dio.dart';

// Mock ApiService for testing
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
  group('ScannerCubit Tests', () {
    late ScannerCubit scannerCubit;
    late ScannerRepository repository;
    late MockApiService mockApiService;

    setUp(() {
      mockApiService = MockApiService();
      repository = ScannerRepository(mockApiService);
      scannerCubit = ScannerCubit(repository);
    });

    tearDown(() {
      scannerCubit.close();
    });

    test('initial state is ScannerInitial', () {
      expect(scannerCubit.state, isA<ScannerInitial>());
    });

    group('fetchStatuses', () {
      final mockStatusesResponse = [
        {'id': 1, 'name': 'Pending'},
        {'id': 2, 'name': 'In Progress'},
        {'id': 3, 'name': 'Completed'},
      ];

      blocTest<ScannerCubit, ScannerState>(
        'emits [ScannerLoading, ScannerStatusesLoaded] when fetch succeeds',
        build: () {
          mockApiService.setMockResponse(mockStatusesResponse);
          return scannerCubit;
        },
        act: (cubit) => cubit.fetchStatuses(),
        expect: () => [isA<ScannerLoading>(), isA<ScannerStatusesLoaded>()],
        verify: (cubit) {
          final state = cubit.state as ScannerStatusesLoaded;
          expect(state.statuses.length, equals(3));
          expect(state.statuses[0].name, equals('Pending'));
          expect(state.statuses[1].name, equals('In Progress'));
          expect(state.statuses[2].name, equals('Completed'));
        },
      );

      blocTest<ScannerCubit, ScannerState>(
        'emits [ScannerLoading, ScannerError] when fetch fails',
        build: () {
          final mockException = DioException(
            requestOptions: RequestOptions(path: '/test'),
            response: Response(
              data: {'message': 'Network error'},
              statusCode: 500,
              requestOptions: RequestOptions(path: '/test'),
            ),
          );
          mockApiService.setMockException(mockException);
          return scannerCubit;
        },
        act: (cubit) => cubit.fetchStatuses(),
        expect: () => [isA<ScannerLoading>(), isA<ScannerError>()],
        verify: (cubit) {
          final state = cubit.state as ScannerError;
          expect(state.message, contains('Network error'));
        },
      );

      blocTest<ScannerCubit, ScannerState>(
        'emits [ScannerLoading, ScannerStatusesLoaded] with empty list',
        build: () {
          mockApiService.setMockResponse(<Map<String, dynamic>>[]);
          return scannerCubit;
        },
        act: (cubit) => cubit.fetchStatuses(),
        expect: () => [isA<ScannerLoading>(), isA<ScannerStatusesLoaded>()],
        verify: (cubit) {
          final state = cubit.state as ScannerStatusesLoaded;
          expect(state.statuses, isEmpty);
        },
      );
    });

    group('createOrderTracking', () {
      final mockRequest = CreateOrderTrackingRequest(
        orderId: 123,
        latitude: 40.7128,
        longitude: -74.0060,
        status: 1,
        notes: 'Test order tracking',
      );

      final mockResponseData = {
        'message': 'Order tracking created successfully',
      };

      blocTest<ScannerCubit, ScannerState>(
        'emits [ScannerCreating, ScannerCreated] when creation succeeds',
        build: () {
          mockApiService.setMockResponse(mockResponseData);
          return scannerCubit;
        },
        act: (cubit) => cubit.createOrderTracking(mockRequest),
        expect: () => [isA<ScannerCreating>(), isA<ScannerCreated>()],
        verify: (cubit) {
          final state = cubit.state as ScannerCreated;
          expect(state.message, equals('Order tracking created successfully'));
        },
      );

      blocTest<ScannerCubit, ScannerState>(
        'emits [ScannerCreating, ScannerError] when creation fails',
        build: () {
          final mockException = DioException(
            requestOptions: RequestOptions(path: '/test'),
            response: Response(
              data: {'message': 'Failed to create order tracking'},
              statusCode: 400,
              requestOptions: RequestOptions(path: '/test'),
            ),
          );
          mockApiService.setMockException(mockException);
          return scannerCubit;
        },
        act: (cubit) => cubit.createOrderTracking(mockRequest),
        expect: () => [isA<ScannerCreating>(), isA<ScannerError>()],
        verify: (cubit) {
          final state = cubit.state as ScannerError;
          expect(state.message, contains('Failed to create order tracking'));
        },
      );
    });

    group('state transitions', () {
      blocTest<ScannerCubit, ScannerState>(
        'can fetch statuses after creating order tracking',
        build: () {
          // First set up response for create order tracking
          mockApiService.setMockResponse({'message': 'Success'});
          return scannerCubit;
        },
        act: (cubit) async {
          await cubit.createOrderTracking(
            CreateOrderTrackingRequest(
              orderId: 456,
              latitude: 0.0,
              longitude: 0.0,
              status: 1,
              notes: '',
            ),
          );
          // Set up response for fetch statuses
          mockApiService.setMockResponse([
            {'id': 1, 'name': 'Pending'},
          ]);
          await cubit.fetchStatuses();
        },
        expect: () => [
          isA<ScannerCreating>(),
          isA<ScannerCreated>(),
          isA<ScannerLoading>(),
          isA<ScannerStatusesLoaded>(),
        ],
      );
    });
  });
}
