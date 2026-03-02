# Chainly - Smart Supply Chain Management App

<div align="center">
  <img src="assets/images/logo.png" alt="Chainly Logo" width="200"/>
  
  <p><strong>An AI-powered Flutter application for comprehensive supply chain management</strong></p>
  
  [![Flutter](https://img.shields.io/badge/Flutter-3.8.1-blue.svg)](https://flutter.dev)
  [![Dart](https://img.shields.io/badge/Dart-3.8.1-blue.svg)](https://dart.dev)
  [![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-green.svg)]()
  [![Status](https://img.shields.io/badge/Status-Production%20Ready-brightgreen.svg)]()
  [![License](https://img.shields.io/badge/License-Private-red.svg)]()
</div>

## 🌟 Overview

Chainly is a cutting-edge supply chain management application that leverages artificial intelligence and modern mobile technology to optimize business operations. Built with Flutter, it provides real-time insights, demand forecasting, quality control, and comprehensive tracking capabilities for modern businesses.

The app serves **two distinct user roles** — **Manager** and **Customer** — each with tailored features and dedicated navigation experiences.

### Key Objectives
- **Optimize Supply Chain Operations**: Streamline processes from procurement to delivery
- **AI-Powered Insights**: Leverage machine learning for demand forecasting and trend analysis
- **Quality Assurance**: Automated defect detection through computer vision
- **Sustainability Focus**: Track and optimize environmental impact
- **Real-time Monitoring**: Live tracking of orders, supplies, and operations

---

## 👥 System Architecture — Dual User Roles

Chainly is designed with a **role-based architecture** that delivers distinct experiences for Managers and Customers:

```
+=========================================================================+
|                             CHAINLY APP                                 |
+=========================================================================+
|                                                                         |
|   +---------------------------------------------------------------+     |
|   |                      SHARED FEATURES                          |     |
|   |  • Authentication (Login, Register, Password Recovery)        |     |
|   |  • Profile Management                                         |     |
|   |  • Onboarding                                                 |     |
|   |  • Navigation Bar Components                                  |     |
|   +---------------------------------------------------------------+     |
|                                 |                                       |
|                +----------------+----------------+                      |
|                |                                 |                      |
|                v                                 v                      |
|   +---------------------------+     +---------------------------+       |
|   |      👔 MANAGER           |     |      🛒 CUSTOMER          |       |
|   +---------------------------+     +---------------------------+       |
|   | Bottom Navigation:        |     | Bottom Navigation:        |       |
|   |  • Home (Dashboard)       |     |  • Home                   |       |
|   |  • Orders                 |     |  • Orders                 |       |
|   |  • Scanner                |     |  • AI ChatBot (center)    |       |
|   |  • Suppliers              |     |  • Notifications          |       |
|   |  • Supplies               |     |  • Profile                |       |
|   +---------------------------+     +---------------------------+       |
|   | Features:                 |     | Features:                 |       |
|   |  • Demand Forecasting     |     |  • Order Tracking         |       |
|   |  • AI Quality Detection   |     |  • AI Assistant           |       |
|   |  • Smart Scanner          |     |  • Push Notifications     |       |
|   |  • Order Management       |     |  • Profile Settings       |       |
|   |  • Supplier Directory     |     |                           |       |
|   |  • Materials Catalog      |     |                           |       |
|   |  • Analytics & Insights   |     |                           |       |
|   +---------------------------+     +---------------------------+       |
|                                                                         |
+=========================================================================+
```

### 👔 Manager Role
Managers have access to the full suite of supply chain management tools:
- **Dashboard**: Real-time business insights and KPIs
- **Demand Forecasting**: AI-powered predictions for inventory optimization
- **Quality Detection**: Video-based defect detection using ML models
- **Smart Scanner**: QR/barcode scanning with GPS tracking
- **Order Management**: Complete order lifecycle control
- **Supplier Directory**: Manage suppliers with sustainability metrics
- **Materials Catalog**: Raw materials inventory management
- **Analytics**: Production line analytics and reporting

### 🛒 Customer Role
Customers have a streamlined experience focused on order tracking and support:
- **Home**: Quick access to key actions and order summaries
- **Order Tracking**: View and track placed orders in real-time
- **AI ChatBot**: Floating AI assistant for instant support (accessible via center nav button)
- **Notifications**: Real-time push notification feed
- **Profile**: Account settings and preferences

---

## 🏗 Technical Architecture

### Clean Architecture with Feature-First Structure

```
lib/
├── config/                    # App-level configuration
│   ├── cache/                 # Cache key constants & helpers
│   ├── routes/                # Named route definitions
│   └── token_storage.dart     # JWT token persistence
│
├── core/                      # Shared cross-cutting concerns
│   ├── di/                    # GetIt dependency injection setup
│   ├── helpers/               # Global utilities & exports barrel
│   ├── networking/            # Dio client, interceptors, API service
│   ├── Theme/                 # App colours, text styles, theme data
│   └── animations/            # flutter_animate utilities & animated widgets
│
└── Feature/                   # Feature modules
    ├── Shared/                # Cross-role features
    │   ├── Auth/              # Login, Register, Password Recovery
    │   ├── Profile/           # User profile management
    │   ├── Nav_bar/           # Navigation components
    │   ├── Onboarding/        # App onboarding
    │   └── widgets/           # Shared UI components
    │
    ├── Manager/               # Manager-only features
    │   ├── Home/              # Dashboard & demand forecasting
    │   ├── Detection/         # AI quality detection & insights
    │   ├── Orders/            # Order management
    │   ├── Scanner/           # QR / barcode scanner
    │   ├── Suppliers/         # Supplier directory
    │   ├── Supplies/          # Supply materials management
    │   └── ChatBot/           # AI assistant (Manager version)
    │
    └── Customer/              # Customer-only features
        ├── Home/              # Customer home screen
        ├── Orders/            # Customer order tracking
        ├── Notifications/     # Push notifications
        ├── Profile/           # Customer profile & settings
        └── ChatBot/           # AI assistant (floating button)
```

### Layer Responsibilities

| Layer | Components | Responsibility |
|-------|------------|----------------|
| **Data** | Models, DataSources, Repositories | JSON serialization, API calls, local caching |
| **Logic** | Cubits, States | Business rules, state transitions |
| **Presentation** | Screens, Widgets | UI rendering, user interaction |

### Navigation Structure

```
/ (splash)
├── /login
├── /signup-role
│   ├── /signup-personal-info   (Manager)
│   └── /register-customer      (Customer)
│
├── /manager-home               (Bottom Nav: Home, Orders, Scanner, Suppliers, Supplies)
│   ├── /forecasting
│   ├── /detection
│   ├── /orders
│   ├── /scanner
│   ├── /suppliers
│   ├── /supplies
│   └── /insights
│
└── /customer-home              (Bottom Nav: Home, Orders, [AI Button], Notifications, Profile)
    ├── /customer-orders
    ├── /customer-notifications
    ├── /customer-profile
    └── [floating centre button] → /chatbot
```

---

## ✨ Features

### 👔 Manager Features

#### 🔮 Demand Forecasting
- **AI-Powered Predictions**: Machine learning algorithms predict demand changes
- **Product Analytics**: Comprehensive product performance analysis
- **Trend Analysis**: Historical data analysis and future projections
- **Inventory Optimization**: Smart recommendations for stock levels

#### 🔍 AI Quality Detection
- **Video Analysis**: AI-powered quality control through video processing
- **Defect Detection**: Automated identification using TFLite models
- **Real-time Reporting**: Instant quality control reports
- **On-device ML**: `carton_model.tflite` & `defect_model.tflite` for offline inference

#### 📱 Smart Scanner
- **QR/Barcode Scanning**: Multi-format code recognition via ML Kit
- **GPS Integration**: Location-based order tracking with Google Maps
- **Status Management**: Dynamic order status updates
- **Batch Processing**: Efficient bulk scanning operations

#### 📦 Order Management
- **Order Lifecycle**: pending → in-progress → delivered
- **Filter & Search**: Advanced filtering and search capabilities
- **Interactive Maps**: `ExpandableLocation` widget for delivery addresses
- **Bulk Import**: CSV/file import via `ImportOrdersSheet`

#### 🏭 Supplies & Suppliers
- **Supplier Directory**: Comprehensive supplier database with sustainability ratings
- **Carbon Footprint Tracking**: Environmental impact monitoring
- **Material Catalog**: Complete materials inventory with pagination
- **Eco-Metrics**: Identify eco-friendly suppliers

#### 📊 Analytics & Insights
- **Production Line Analytics**: Performance monitoring and optimization
- **Dashboard Views**: Real-time business intelligence
- **Paginated Records**: Efficient data loading with skeleton states

### 🛒 Customer Features

#### 🏠 Customer Home
- Quick access to order summaries and key actions
- Personalized welcome experience

#### 📋 Order Tracking
- View all placed orders with real-time status
- Detailed order information and history

#### 🤖 AI ChatBot
- Floating AI button in center of navigation bar
- Conversational assistant for order tracking and support
- Natural language processing for customer queries

#### 🔔 Notifications
- Real-time push notification feed
- Order status updates and alerts

#### 👤 Profile
- Account details and settings
- Logout and account management

---

## 🎨 UI/UX & Animations

Chainly features **professional animations** powered by `flutter_animate`:

### Animation System
- **Staggered Entrances**: Lists and grids animate sequentially
- **Micro-interactions**: Tap feedback, scale effects, and hover states
- **Smooth Transitions**: Page transitions and state changes
- **Loading States**: Skeleton animations via `skeletonizer`
- **Counter Animations**: Animated number transitions for insights

### Design System

| Token | Value |
|-------|-------|
| **Primary Font** | Lufga (Regular, Medium, Italic) |
| **Responsive Scaling** | `flutter_screenutil` |
| **Spacing Utilities** | `verticalSpace()` / `horizontalSpace()` |
| **Loading States** | `Skeletonizer` for consistent loading UI |

---

## 🛠 Tech Stack

### Core
| Technology | Version | Purpose |
|------------|---------|---------|
| Flutter | 3.8.1 | Cross-platform framework |
| Dart | 3.8.1 | Programming language |
| BLoC/Cubit | 9.1.1 | State management |

### Networking & Storage
| Package | Purpose |
|---------|---------|
| `dio` | HTTP client with interceptors |
| `flutter_secure_storage` | Encrypted token storage |
| `sqflite` | Local SQLite database |
| `shared_preferences` | Lightweight key-value storage |

### AI & ML
| Package | Purpose |
|---------|---------|
| `tflite_flutter` | On-device TensorFlow Lite |
| `google_mlkit_barcode_scanning` | ML Kit barcode detection |

### Hardware Integration
| Package | Purpose |
|---------|---------|
| `camera` | Camera stream access |
| `mobile_scanner` | QR/barcode scanning |
| `geolocator` | GPS location services |
| `google_maps_flutter` | Interactive maps |

### UI & Animation
| Package | Purpose |
|---------|---------|
| `flutter_animate` | Professional animations |
| `flutter_screenutil` | Responsive layout |
| `skeletonizer` | Loading skeletons |
| `percent_indicator` | Progress indicators |

---

## 📸 Screenshots

<div align="center">
 <img width="1280" height="720" alt="Chainly App Screenshots" src="https://github.com/user-attachments/assets/dc788c21-2e23-4c7e-b3ef-4e850a061fd0" />
</div>

---

## 🎬 Feature Demos

Explore Chainly's features through these video demonstrations:

| Feature | Description | Demo |
|---------|-------------|------|
| 🚀 **Intro & Authentication** | App introduction, login, and registration flow | [Watch Demo](assets/videos/intro_auth.mp4) |
| 🔮 **Demand Forecasting** | AI-powered demand predictions and product analytics | [Watch Demo](assets/videos/demand_forecasting.mp4) |
| 🔍 **Quality Detection** | Video-based AI defect detection and reporting | [Watch Demo](assets/videos/quality_detection.mp4) |
| 📦 **Orders Management** | Order lifecycle, tracking, and status updates | [Watch Demo](assets/videos/orders.mp4) |
| 🏭 **Suppliers** | Supplier directory with sustainability metrics | [Watch Demo](assets/videos/Suppliers.mp4) |
| 🤖 **AI ChatBot** | Conversational AI assistant for support | [Watch Demo](assets/videos/chatbot.mp4) |

### 📺 Full App Demo
[▶️ Watch Complete Demo on Google Drive](https://drive.google.com/file/d/1ELwXK9YE3TGJMXD9PRWq_7IlhbmH5o2e/view?usp=sharing)

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.8.1+
- Dart SDK 3.8.1+
- Android Studio / VS Code
- Android API 21+ / iOS 12+

### Installation

```bash
# Clone the repository
git clone https://github.com/SCM-DevIgnite/Chainly-App.git
cd Chainly-App

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Build Commands

```bash
# Development
flutter run

# Release — Android APK
flutter build apk --release

# Release — Android App Bundle
flutter build appbundle --release

# Release — iOS
flutter build ipa --release

# Run tests
flutter test

# Generate launcher icons
dart run flutter_launcher_icons
```

---

## 🔒 Security

- **JWT Authentication** with secure token storage (Android Keystore / iOS Keychain)
- **Automatic Token Refresh** via Dio interceptors
- **Runtime Permissions** requested contextually
- **No Sensitive Data Logging** in production builds

---

## 📖 Documentation

Comprehensive documentation is available in the `/docs` directory:

| Document | Description |
|----------|-------------|
| [Technical Specs](docs/technical_specs.md) | Architecture, API, configuration |
| [Mobile Implementation](docs/mobile_implementation.md) | Full mobile development details |
| [Development Guide](docs/flutter_development_guide.md) | Development workflow & standards |
| [Demand Forecasting](docs/features/demand_forecasting.md) | AI forecasting feature |
| [Quality Detection](docs/features/detection_feature.md) | ML quality detection |
| [Scanner Feature](docs/features/scanner_feature.md) | QR/barcode scanner |
| [Orders & Supplies](docs/features/orders_supplies_management.md) | Management features |

---

## 🤝 Contributing

Contributions are welcome! Please follow our code standards and Clean Architecture principles.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is private and proprietary. All rights reserved.

---

<div align="center">
  <p><strong>Built with ❤️ using Flutter</strong></p>
  <p><strong>Chainly</strong> — Smart Supply Chain Management</p>
  <p>© 2026 SCM-DevIgnite. All rights reserved.</p>
</div>

