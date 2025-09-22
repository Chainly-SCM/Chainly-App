
# Chainly - Smart Supply Chain Management App

<div align="center">
  <img src="assets/DevIgnite.png" alt="Chainly Logo" width="200"/>
  
  <p><strong>An AI-powered Flutter application for comprehensive supply chain management</strong></p>
  
  [![Flutter](https://img.shields.io/badge/Flutter-3.8.1-blue.svg)](https://flutter.dev)
  [![Dart](https://img.shields.io/badge/Dart-3.8.1-blue.svg)](https://dart.dev)
  [![License](https://img.shields.io/badge/License-Private-red.svg)]()
</div>

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Screenshots](#screenshots)
- [Technology Stack](#technology-stack)
- [Project Architecture](#project-architecture)
- [Getting Started](#getting-started)
- [Installation](#installation)
- [Configuration](#configuration)
- [Usage](#usage)
- [API Documentation](#api-documentation)
- [Testing](#testing)
- [Contributing](#contributing)
- [Documentation](#documentation)

## 🌟 Overview

Chainly is a cutting-edge supply chain management application that leverages artificial intelligence and modern mobile technology to optimize business operations. Built with Flutter, it provides real-time insights, demand forecasting, quality control, and comprehensive tracking capabilities for modern businesses.

### Key Objectives
- **Optimize Supply Chain Operations**: Streamline processes from procurement to delivery
- **AI-Powered Insights**: Leverage machine learning for demand forecasting and trend analysis
- **Quality Assurance**: Automated defect detection through computer vision
- **Sustainability Focus**: Track and optimize environmental impact
- **Real-time Monitoring**: Live tracking of orders, supplies, and operations

## ✨ Features

### 🔮 Demand Forecasting
- **AI-Powered Predictions**: Machine learning algorithms predict demand changes
- **Product Analytics**: Comprehensive product performance analysis
- **Trend Analysis**: Historical data analysis and future projections
- **Inventory Optimization**: Smart recommendations for stock levels

### 🔍 Quality Detection
- **Video Analysis**: AI-powered quality control through video processing
- **Defect Detection**: Automated identification of product defects
- **QR Code Scanning**: Batch processing with QR code recognition
- **Real-time Reporting**: Instant quality control reports

### 📱 Smart Scanner
- **QR/Barcode Scanning**: Multi-format code recognition
- **GPS Integration**: Location-based order tracking
- **Status Management**: Dynamic order status updates
- **Note Taking**: Detailed documentation capabilities

### 📦 Order Management
- **Order Tracking**: Complete order lifecycle monitoring
- **Status Updates**: Real-time order status management
- **Filter & Search**: Advanced filtering and search capabilities
- **Historical Data**: Comprehensive order history

### 🏭 Supplies Management
- **Supplier Directory**: Comprehensive supplier database
- **Material Catalog**: Complete materials inventory
- **Carbon Footprint Tracking**: Environmental impact monitoring
- **Sustainability Metrics**: Eco-friendly supplier identification

### 📊 Analytics & Insights
- **Production Line Analytics**: Performance monitoring and optimization
- **Report Generation**: Comprehensive reporting capabilities
- **Dashboard Views**: Real-time business intelligence
- **Export Capabilities**: Data export for further analysis

## 📸 Screenshots

<div align="center">
  <img src="assets/images/warehouse1.jpg" alt="Warehouse Management" width="250"/>
  <img src="assets/images/warehouse2.jpg" alt="Supply Chain" width="250"/>
  <img src="assets/images/customer.png" alt="Customer Interface" width="250"/>
</div>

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

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.8.1 or higher
- Dart SDK 3.8.1 or higher
- Android Studio / VS Code
- Git

### Development Environment Setup

1. **Install Flutter**
   ```bash
   # Follow official Flutter installation guide
   # https://docs.flutter.dev/get-started/install
   ```

2. **Verify Installation**
   ```bash
   flutter doctor
   ```

3. **Clone Repository**
   ```bash
   git clone https://github.com/salma-elmaghawry/Chainly-App.git
   cd Chainly-App
   ```

## 📦 Installation

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Generate Code (if needed)
```bash
flutter packages pub run build_runner build
```

### 3. Platform Setup

#### Android
```bash
# Navigate to android directory
cd android

# Clean and rebuild
./gradlew clean
./gradlew build

# Back to root
cd ..
```

#### iOS
```bash
# Navigate to iOS directory
cd ios

# Install pods
pod install

# Back to root
cd ..
```

## ⚙️ Configuration

### 1. Environment Setup
Create environment configuration files:

```dart
// lib/core/networking/api_constants.dart
class ApiConstants {
  static const String apiBaseUrl = 'your-api-base-url';
  static const String socketUrl = 'your-socket-url';
}
```

### 2. API Configuration
Update API endpoints in the constants file according to your backend setup.

### 3. Platform Permissions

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

## 🖥 Usage

### Running the App

#### Development Mode
```bash
# Run on connected device/emulator
flutter run

# Run with specific flavor
flutter run --flavor development

# Run with hot reload
flutter run --hot
```

#### Build for Production
```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

### Testing
```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test file
flutter test test/widget_test.dart
```

## 📚 API Documentation

The app integrates with a comprehensive backend API providing:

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

### Test Coverage
```bash
# Generate coverage report
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

## 🤝 Contributing

### Development Workflow

1. **Fork the Repository**
2. **Create Feature Branch**
   ```bash
   git checkout -b feature/amazing-feature
   ```

3. **Follow Code Standards**
   - Use Dart naming conventions
   - Follow Clean Architecture principles
   - Write comprehensive tests
   - Document complex logic

4. **Commit Changes**
   ```bash
   git commit -m 'feat: add amazing feature'
   ```

5. **Push to Branch**
   ```bash
   git push origin feature/amazing-feature
   ```

6. **Open Pull Request**

### Code Quality
```bash
# Analyze code
flutter analyze

# Format code
dart format .

# Run lints
flutter packages pub run dart_code_metrics:metrics analyze lib
```

## 📖 Documentation

Comprehensive documentation is available in the `/docs` directory:

- **[Demand Forecasting Feature](docs/features/demand_forecasting.md)** - AI-powered demand prediction
- **[Detection Feature](docs/features/detection_feature.md)** - Quality control and video analysis
- **[Scanner Feature](docs/features/scanner_feature.md)** - QR scanning and order tracking
- **[Orders & Supplies Management](docs/features/orders_supplies_management.md)** - Supply chain operations
- **[Flutter Development Guide](docs/flutter_development_guide.md)** - Technical implementation guide

### Feature-Specific Documentation

Each feature includes:
- Architecture overview
- Data models
- State management
- API integration
- Usage examples
- Best practices

## 🔒 Security

### Data Protection
- **Secure Storage**: Sensitive data encrypted using flutter_secure_storage
- **Token Management**: JWT tokens with automatic refresh
- **API Security**: Bearer token authentication
- **Input Validation**: Comprehensive input sanitization

### Privacy Considerations
- **Location Data**: GPS coordinates used only for order tracking
- **Camera Access**: Used exclusively for QR scanning
- **Data Minimization**: Only necessary data collected

## 🚀 Performance

### Optimization Strategies
- **Lazy Loading**: Efficient data loading patterns
- **State Management**: Optimized BLoC implementations
- **Image Caching**: Cached network images
- **Memory Management**: Proper resource disposal

### Monitoring
- **Error Tracking**: Comprehensive error logging
- **Performance Metrics**: App performance monitoring
- **User Analytics**: Usage pattern analysis

## 🌱 Sustainability Features

### Environmental Impact Tracking
- **Carbon Footprint**: Supplier and material impact measurement
- **Sustainability Metrics**: Eco-friendly option identification
- **Green Alternatives**: Sustainable choice recommendations
- **Impact Reporting**: Environmental impact reports

## 📞 Support

### Getting Help
- **Documentation**: Check feature-specific docs
- **Issues**: Report bugs via GitHub Issues
- **Development**: Follow development guide

### Contact Information
- **Repository**: [GitHub - Chainly App](https://github.com/salma-elmaghawry/Chainly-App)
- **Owner**: salma-elmaghawry
- **Branch**: development

## 📄 License

This project is private and proprietary. All rights reserved.

---

<div align="center">
  <p><strong>Built with ❤️ using Flutter</strong></p>
  <p>© 2024 Chainly App. All rights reserved.</p>
</div>

