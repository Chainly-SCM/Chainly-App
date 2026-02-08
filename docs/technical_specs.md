# Chainly - Technical Specifications

Detailed technical documentation for the Chainly Smart Supply Chain Management App.

## 🏗 Project Architecture

Chainly follows Clean Architecture principles with a feature-first approach:

```
lib/
├── config/                 # Configuration files
│   ├── cache/             # Cache management
│   ├── routes/            # Navigation routing
│   └── token_storage.dart # Authentication tokens
├── core/                  # Shared core functionality
│   ├── di/               # Dependency injection
│   ├── helpers/          # Utility functions
│   ├── networking/       # API services
│   ├── theme/           # UI theme and styling
│   └── utils/           # Reusable UI components
└── feature/              # Feature modules
    ├── Auth/             # Authentication
    ├── Detection/        # Quality detection
    ├── home/            # Demand forecasting
    ├── Scanner/         # QR/Barcode scanning
    ├── orders/          # Order management
    ├── Supplies/        # Supply chain management
    └── Insights/        # Analytics and reporting
```

### Architecture Layers

#### Data Layer
- **Models**: Data structures with JSON serialization
- **Repositories**: Data source abstraction
- **Services**: External API communication

#### Logic Layer
- **Cubits**: Business logic and state management
- **States**: UI state definitions

#### Presentation Layer
- **Screens**: Complete screen widgets
- **Widgets**: Reusable UI components


## 🛠 Technology Stack

### Frontend
- **Flutter 3.8.1**: Cross-platform mobile development
- **Dart 3.8.1**: Programming language
- **BLoC Pattern**: State management architecture
- **GetIt**: Dependency injection

### State Management
- **flutter_bloc**: ^9.1.1 - State management
- **equatable**: ^2.0.7 - Value equality

### Networking
- **dio**: ^5.9.0 - HTTP client
- **pretty_dio_logger**: ^1.4.0 - Network logging

### UI/UX
- **flutter_screenutil**: ^5.9.3 - Responsive design
- **google_fonts**: ^6.3.1 - Typography
- **percent_indicator**: ^4.2.5 - Progress indicators

### Hardware Integration
- **camera**: ^0.11.2 - Camera access
- **mobile_scanner**: ^7.0.1 - QR/Barcode scanning
- **geolocator**: ^14.0.2 - GPS location
- **google_maps_flutter**: ^2.9.0 - Maps integration

### Storage & Security
- **flutter_secure_storage**: ^9.2.4 - Secure data storage
- **shared_preferences**: ^2.5.3 - Local preferences

### Development Tools
- **flutter_lints**: ^5.0.0 - Code analysis
- **mockito**: ^5.4.4 - Testing framework
- **build_runner**: ^2.4.13 - Code generation

## ⚙️ Configuration & Environment

### Environment Setup
Create environment configuration files:

```dart
// lib/core/networking/api_constants.dart
class ApiConstants {
  static const String apiBaseUrl = 'your-api-base-url';
  static const String socketUrl = 'your-socket-url';
}
```

### Platform Permissions

#### Android (`android/app/src/main/AndroidManifest.xml`)
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

#### iOS (`ios/Runner/Info.plist`)
```xml
<key>NSCameraUsageDescription</key>
<string>Camera access for QR code scanning</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>Location access for order tracking</string>
```

## 📚 API Documentation

### Authentication Endpoints
- `POST /auth/login` - User authentication
- `POST /auth/signup` - User registration
- `POST /auth/forgot-password` - Password recovery

### Forecasting Endpoints
- `GET /products` - Product catalog
- `GET /products/top/{count}` - Top products
- `POST /predict/{productId}` - Demand prediction

### Detection Endpoints
- `POST /video/upload` - Upload video for analysis
- `GET /video/status/{sessionId}` - Processing status
- `GET /video/download/{sessionId}` - Download results

### Scanner Endpoints
- `GET /orders/statuses` - Order statuses
- `POST /orders/tracking` - Create tracking entry

### Supplies Endpoints
- `GET /materials` - Materials catalog
- `GET /suppliers` - Suppliers directory
- `GET /materials/{id}/suppliers` - Suppliers by material

## 🧪 Testing

### Test Structure
```
test/
├── unit/           # Unit tests
├── widget/         # Widget tests
├── integration/    # Integration tests
└── helpers/        # Test utilities
```

### Running Tests
```bash
# Unit tests
flutter test test/unit/

# Widget tests
flutter test test/widget/

# Integration tests
flutter test integration_test/
```

## 🔒 Security & Performance

### Data Protection
- **Secure Storage**: Sensitive data encrypted using flutter_secure_storage
- **Token Management**: JWT tokens with automatic refresh
- **API Security**: Bearer token authentication

### Performance Optimization
- **Lazy Loading**: Efficient data loading patterns
- **State Management**: Optimized BLoC implementations
- **Image Caching**: Cached network images

## 🌱 Sustainability Tracking
- **Carbon Footprint**: Supplier and material impact measurement
- **Sustainability Metrics**: Eco-friendly option identification
- **Green Alternatives**: Sustainable choice recommendations
