# Chainly App - Flutter Development Documentation

## Overview
Chainly is a comprehensive supply chain management Flutter application built with modern architecture patterns, state management, and best practices. This documentation covers the project structure, development guidelines, and technical implementation details.

## Project Architecture

### Clean Architecture Pattern
The app follows Clean Architecture principles with clear separation of concerns:

```
lib/
├── config/           # Configuration files
├── core/            # Core utilities and shared components
└── feature/         # Feature-based organization
    └── [feature_name]/
        ├── data/         # Data layer (models, repos, services)
        ├── logic/        # Business logic (cubits/blocs)
        └── presentation/ # UI layer (screens, widgets)
```

### Layer Responsibilities

#### 1. Data Layer (`/data/`)
- **Models**: Data models with JSON serialization
- **Repositories**: Data source abstraction
- **Services**: External API communication

#### 2. Logic Layer (`/logic/`)
- **Cubits/Blocs**: State management and business logic
- **State Classes**: State definitions for UI reactivity

#### 3. Presentation Layer (`/presentation/`)
- **Screens**: Full-screen widgets
- **Widgets**: Reusable UI components

## Core Technologies

### State Management - BLoC Pattern
```yaml
dependencies:
  flutter_bloc: ^9.1.1
  equatable: ^2.0.7
```

**BLoC Architecture Benefits:**
- **Separation of Concerns**: Clear separation between UI and business logic
- **Testability**: Easy unit testing of business logic
- **Predictability**: Unidirectional data flow
- **Scalability**: Excellent for large applications

### Dependency Injection - GetIt
```yaml
dependencies:
  get_it: ^8.2.0
```

**Service Location Pattern:**
```dart
final getIt = GetIt.instance;

// Registration
getIt.registerLazySingleton<ApiService>(() => ApiService(getIt<Dio>()));
getIt.registerFactory(() => SignUpCubit(getIt<SignUpRepo>()));

// Usage
final cubit = getIt<SignUpCubit>();
```

### Network Layer - Dio
```yaml
dependencies:
  dio: ^5.9.0
  pretty_dio_logger: ^1.4.0
```

**Features:**
- **Interceptors**: Automatic token management
- **Error Handling**: Comprehensive error management
- **Logging**: Request/response logging for debugging
- **Timeout Management**: Configurable timeouts

## Project Structure Deep Dive

### Configuration Layer (`/config/`)
```
config/
├── cache/
│   ├── cache_const.dart      # Cache constants
│   └── cache_helper.dart     # Secure storage wrapper
├── routes/
│   ├── app_router.dart       # Route generation
│   └── routes.dart           # Route definitions
└── token_storage.dart        # Token management
```

### Core Layer (`/core/`)
```
core/
├── di/
│   └── dependency_injection.dart  # Service registration
├── helpers/
│   ├── app_regex.dart            # Validation patterns
│   ├── extensions.dart           # Dart extensions
│   ├── token_helper.dart         # Token utilities
│   └── validators.dart           # Input validation
├── networking/
│   ├── api_constants.dart        # API endpoints
│   ├── api_service.dart          # HTTP client
│   └── dio_error_handler.dart    # Error handling
├── theme/
│   ├── app_colors.dart           # Color palette
│   ├── app_text_styles.dart      # Typography
│   └── constants.dart            # UI constants
└── utils/
    ├── custom_text_field.dart    # Reusable components
    ├── pagination_widget.dart    # Pagination UI
    └── search_widget.dart        # Search functionality
```

## State Management Implementation

### Cubit Structure
```dart
class FeatureCubit extends Cubit<FeatureState> {
  final FeatureRepository repository;
  
  FeatureCubit(this.repository) : super(FeatureInitial());
  
  Future<void> performAction() async {
    emit(FeatureLoading());
    try {
      final result = await repository.getData();
      emit(FeatureLoaded(result));
    } catch (e) {
      emit(FeatureError(e.toString()));
    }
  }
}
```

### State Classes
```dart
abstract class FeatureState extends Equatable {
  const FeatureState();
  @override
  List<Object?> get props => [];
}

class FeatureInitial extends FeatureState {}

class FeatureLoading extends FeatureState {}

class FeatureLoaded extends FeatureState {
  final DataModel data;
  const FeatureLoaded(this.data);
  @override
  List<Object?> get props => [data];
}

class FeatureError extends FeatureState {
  final String message;
  const FeatureError(this.message);
  @override
  List<Object?> get props => [message];
}
```

### BlocBuilder Usage
```dart
BlocBuilder<FeatureCubit, FeatureState>(
  builder: (context, state) {
    if (state is FeatureLoading) {
      return const CircularProgressIndicator();
    } else if (state is FeatureLoaded) {
      return DataWidget(data: state.data);
    } else if (state is FeatureError) {
      return ErrorWidget(message: state.message);
    }
    return const InitialWidget();
  },
);
```

## API Integration

### ApiService Configuration
```dart
class ApiService {
  final Dio dio;

  ApiService(this.dio) {
    dio.options.baseUrl = ApiConstants.apiBaseUrl;
    dio.options.connectTimeout = const Duration(minutes: 5);
    dio.options.receiveTimeout = const Duration(minutes: 5);
    
    // Token Interceptor
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        String? token = await TokenHelper.getToken();
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          await TokenHelper.clearToken();
          // Navigate to login
        }
        handler.next(error);
      },
    ));
  }
}
```

### Repository Pattern
```dart
class FeatureRepository {
  final ApiService apiService;
  
  FeatureRepository(this.apiService);
  
  Future<List<DataModel>> getData() async {
    try {
      final response = await apiService.dio.get('/endpoint');
      return (response.data as List)
          .map((json) => DataModel.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
```

## Error Handling Strategy

### Network Error Handling
```dart
String handleDioError(DioException error, {String? defaultMessage}) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.receiveTimeout:
      return 'Connection timeout. Please try again.';
    case DioExceptionType.badResponse:
      return _handleHttpError(error.response);
    case DioExceptionType.connectionError:
      return 'No internet connection.';
    default:
      return defaultMessage ?? 'Something went wrong.';
  }
}
```

### State-based Error Handling
```dart
// Preserve data during errors
class FeatureError extends FeatureState {
  final String message;
  final List<DataModel> oldData;
  
  const FeatureError({
    required this.message,
    this.oldData = const [],
  });
}
```

## Navigation & Routing

### Route Management
```dart
class AppRouter {
  Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<HomeCubit>(),
            child: const HomeScreen(),
          ),
        );
      // Additional routes...
      default:
        return MaterialPageRoute(
          builder: (_) => const NotFoundScreen(),
        );
    }
  }
}
```

### Navigation Constants
```dart
class Routes {
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String home = '/home';
  static const String scanner = '/scanner';
  // Additional routes...
}
```

## UI/UX Guidelines

### Design System
```dart
class AppColors {
  static const Color primary = Color(0xFF1976D2);
  static const Color secondary = Color(0xFF424242);
  static const Color background = Color(0xFFF5F5F5);
  static const Color error = Color(0xFFD32F2F);
}

class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    fontFamily: 'Lufga',
  );
  static const TextStyle body = TextStyle(
    fontSize: 16,
    fontFamily: 'Lufga',
  );
}
```

### Responsive Design
```yaml
dependencies:
  flutter_screenutil: ^5.9.3
```

```dart
// Screen initialization
ScreenUtilInit(
  designSize: const Size(390, 844),
  minTextAdapt: true,
  child: MaterialApp(...),
);

// Usage
Container(
  width: 200.w,  // Responsive width
  height: 100.h, // Responsive height
  padding: EdgeInsets.all(16.r), // Responsive padding
);
```

## Testing Strategy

### Unit Testing
```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  bloc_test: ^10.0.0
  mockito: ^5.4.4
  build_runner: ^2.4.13
```

### Cubit Testing Example
```dart
void main() {
  group('FeatureCubit', () {
    late FeatureCubit cubit;
    late MockRepository mockRepository;
    
    setUp(() {
      mockRepository = MockRepository();
      cubit = FeatureCubit(mockRepository);
    });
    
    blocTest<FeatureCubit, FeatureState>(
      'emits [Loading, Loaded] when data is fetched successfully',
      build: () {
        when(mockRepository.getData())
            .thenAnswer((_) async => [testData]);
        return cubit;
      },
      act: (cubit) => cubit.fetchData(),
      expect: () => [
        FeatureLoading(),
        FeatureLoaded([testData]),
      ],
    );
  });
}
```

## Security Implementation

### Token Management
```dart
class TokenHelper {
  static Future<String?> getToken() async {
    return await CacheHelper.getSecureData(
      key: CacheConstants.userToken,
    );
  }
  
  static Future<void> saveToken(String token) async {
    await CacheHelper.saveSecureData(
      key: CacheConstants.userToken,
      value: token,
    );
  }
  
  static Future<void> clearToken() async {
    await CacheHelper.deleteSecureData(
      key: CacheConstants.userToken,
    );
  }
}
```

### Secure Storage
```yaml
dependencies:
  flutter_secure_storage: ^9.2.4
```

## Performance Optimizations

### 1. State Management Optimizations
- **Immutable States**: Using Equatable for efficient comparisons
- **Selective Rebuilds**: BlocBuilder with buildWhen conditions
- **State Preservation**: Maintaining data during loading states

### 2. Network Optimizations
- **Request Caching**: Dio cache interceptors
- **Connection Pooling**: Efficient HTTP connections
- **Timeout Management**: Prevent hanging requests

### 3. UI Optimizations
- **Lazy Loading**: Paginated data loading
- **Image Optimization**: Cached network images
- **List Performance**: Efficient list rendering

## Development Workflow

### 1. Feature Development
```bash
# Create feature branch
git checkout -b feature/new-feature

# Create feature structure
mkdir -p lib/feature/feature_name/{data,logic,presentation}/{models,repos,cubits,screens,widgets}

# Implement layers
# 1. Data models and repositories
# 2. Business logic (cubits)
# 3. UI components

# Register dependencies
# Add to dependency_injection.dart

# Add routes
# Update app_router.dart
```

### 2. Code Organization
- **Feature-first**: Organize by features, not layers
- **Barrel Exports**: Use index.dart files for clean imports
- **Consistent Naming**: Follow Dart naming conventions
- **Documentation**: Document complex business logic

### 3. Quality Assurance
```bash
# Static analysis
flutter analyze

# Format code
dart format .

# Run tests
flutter test

# Generate coverage
flutter test --coverage
```

## Deployment Guidelines

### Build Configuration
```yaml
# pubspec.yaml
version: 1.0.0+1

flutter:
  uses-material-design: true
  assets:
    - assets/images/
    - assets/icons/
    - assets/fonts/
```

### Platform-specific Configuration
- **Android**: Configure gradle files, permissions
- **iOS**: Update Info.plist, capabilities
- **Web**: Configure index.html, PWA settings

## Best Practices Summary

### 1. Architecture
- ✅ Follow Clean Architecture principles
- ✅ Use feature-based organization
- ✅ Implement proper separation of concerns
- ✅ Apply SOLID principles

### 2. State Management
- ✅ Use BLoC pattern for complex state
- ✅ Implement proper error handling
- ✅ Preserve data during loading states
- ✅ Use Equatable for state comparisons

### 3. Code Quality
- ✅ Write comprehensive tests
- ✅ Follow Dart style guidelines
- ✅ Use meaningful naming conventions
- ✅ Document complex logic

### 4. Performance
- ✅ Implement lazy loading
- ✅ Optimize network requests
- ✅ Use efficient UI patterns
- ✅ Monitor memory usage

### 5. Security
- ✅ Secure token storage
- ✅ Validate user inputs
- ✅ Handle sensitive data properly
- ✅ Implement proper authentication

This Flutter development documentation provides a comprehensive guide for developing, maintaining, and scaling the Chainly application with modern best practices and architectural patterns.