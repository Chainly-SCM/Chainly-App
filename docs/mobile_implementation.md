# 5.3 Mobile

Chainly's mobile application is a cross-platform supply chain management system built to serve two distinct user roles — **Manager** and **Customer** — delivering AI-powered features, real-time order tracking, quality detection, and sustainability insights through a modern, responsive interface.

---

## 5.3.1 Development Platform and Framework

The mobile application is developed using **Flutter**, Google's open-source UI SDK, which enables a single codebase to compile natively for both Android and iOS platforms.

| Property | Detail |
|---|---|
| **Framework** | Flutter 3.8.1 |
| **Language** | Dart 3.8.1 |
| **Target Platforms** | Android, iOS |
| **Minimum SDK** | Android API 21+ / iOS 12+ |
| **App Name** | Chainly |
| **Version** | 1.0.0+1 |

Flutter was chosen for this project because it delivers native performance on both platforms from a single codebase, which is critical for a graduation project where development time must be optimised without compromising the quality of the final product. The Dart language provides strong typing, async/await primitives, and first-class support for reactive programming — all of which align well with the BLoC state management pattern used throughout the application.

---

## 5.3.2 Architecture Pattern

Chainly follows **Clean Architecture** principles combined with a **Feature-First** folder structure. Each feature module is self-contained and separated into the following layers:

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
│   └── utils/                 # Reusable UI components (buttons, headers…)
│
└── Feature/                   # Feature modules
    ├── Shared/                # Cross-role features (Auth, Profile, NavBar)
    ├── Manager/               # Manager-only features
    │   ├── Home/              # Dashboard & demand forecasting
    │   ├── Detection/         # AI quality detection & insights
    │   ├── Orders/            # Order management
    │   ├── Scanner/           # QR / barcode scanner
    │   ├── Suppliers/         # Supplier directory
    │   └── Supplies/          # Supply materials management
    └── Customer/              # Customer-only features
        ├── Home/              # Customer home screen
        ├── Orders/            # Customer order tracking
        ├── Notifications/     # Push notifications
        ├── Profile/           # Customer profile & settings
        └── ChatBot/           # AI assistant (floating button)
```

### Layer Responsibilities

| Layer | Components | Responsibility |
|---|---|---|
| **Data** | Models, Remote/Local DataSources, Repositories | JSON serialisation, API calls, local caching |
| **Logic** | Cubits, States | Business rules, state transitions |
| **Presentation** | Screens, Widgets | UI rendering, user interaction |

This separation ensures each layer can be developed, tested, and replaced independently, making the codebase highly maintainable.

---

## 5.3.3 Key Technologies and Libraries

### State Management
| Package | Version | Purpose |
|---|---|---|
| `flutter_bloc` | ^9.1.1 | BLoC/Cubit state management |
| `equatable` | ^2.0.7 | Value equality for state comparison |

### Networking
| Package | Version | Purpose |
|---|---|---|
| `dio` | ^5.9.0 | HTTP client for REST API communication |
| `pretty_dio_logger` | ^1.4.0 | Network request/response logging |

### UI & Design
| Package | Version | Purpose |
|---|---|---|
| `flutter_screenutil` | ^5.9.3 | Responsive layout scaling |
| `google_fonts` | ^6.3.1 | Custom typography |
| `flutter_svg` | ^2.2.3 | SVG asset rendering |
| `percent_indicator` | ^4.2.5 | Circular & linear progress indicators |
| `skeletonizer` | ^2.1.0+1 | Loading skeleton animations |
| `gap` | ^3.0.1 | Consistent spacing widgets |
| `slide_to_act` | ^2.0.0 | Swipe-to-confirm action button |
| `im_stepper` | ^1.0.1+1 | Step indicator for multi-step forms |
| `pinput` | ^5.0.1 | OTP / PIN input field |
| `dropdown_button2` | ^2.3.9 | Enhanced dropdown widget |

### Hardware Integration
| Package | Version | Purpose |
|---|---|---|
| `camera` | ^0.11.2 | Camera stream access for video |
| `mobile_scanner` | ^7.0.1 | QR code & barcode scanning |
| `geolocator` | ^14.0.2 | GPS location services |
| `google_maps_flutter` | ^2.9.0 | Interactive maps for order tracking |
| `image_picker` | ^1.2.0 | Gallery & camera image selection |
| `file_picker` | ^8.1.4 | File selection for import/export |
| `permission_handler` | ^12.0.1 | Runtime permission management |

### Storage
| Package | Version | Purpose |
|---|---|---|
| `flutter_secure_storage` | ^9.2.4 | Encrypted storage for tokens |
| `shared_preferences` | ^2.5.3 | Lightweight key-value preferences |
| `sqflite` | ^2.4.2 | Local SQLite database |

### AI & Machine Learning
| Package | Version | Purpose |
|---|---|---|
| `tflite_flutter` | ^0.12.1 | On-device TensorFlow Lite inference |
| `google_mlkit_barcode_scanning` | ^0.14.1 | ML Kit barcode detection |
| `image` | ^4.5.4 | Image processing utilities |
| `video_player` | ^2.10.0 | Video playback for analysis results |

### Dependency Injection & Testing
| Package | Version | Purpose |
|---|---|---|
| `get_it` | ^8.2.0 | Service locator / DI container |
| `mockito` | ^5.4.4 | Mocking framework for unit tests |
| `bloc_test` | ^10.0.0 | BLoC/Cubit test utilities |
| `build_runner` | ^2.4.13 | Code generation |

---

## 5.3.4 Core Features Implementation

### Authentication & Role Management
The app supports two user roles — **Manager** and **Customer** — selected during registration. Authentication uses a JWT token flow with secure token storage and automatic refresh via Dio interceptors.

- `SignUpRoleScreen` — role selection (Manager / Customer) with a 4-step stepper
- `LoginScreen` — credential-based login
- `ForgotPasswordScreen` — password recovery via OTP
- Tokens are persisted in `flutter_secure_storage` and injected into every API request via a Dio interceptor
- After login, Managers land on the Manager dashboard; Customers land on the Customer home with its own bottom navigation

### Demand Forecasting (Manager)
- Fetches the top rising products via `GET /products/top/{count}`
- Sends a product ID to `POST /predict/{productId}` and renders an AI-generated demand forecast
- `ForecastingCubit` manages loading, success, and error states
- `HomeScreen` displays a "Rising Demands" list and a today's insights summary

### AI Quality Detection (Manager)
- Managers upload a production video which is processed server-side
- `VideoAnalysisScreen` tracks upload progress and transitions to a "Preparing your video…" state on completion
- Results are retrieved via polling `GET /video/status/{sessionId}` and displayed as defect reports
- On-device TFLite models (`carton_model.tflite`, `defect_model.tflite`) support offline inference scenarios

### Smart Scanner (Manager)
- Uses `mobile_scanner` to read QR codes and barcodes in real time
- Decoded order IDs are matched against the backend and the order status is updated
- GPS coordinates captured with `geolocator` are attached to each tracking entry

### Order Management (Manager)
- Full order lifecycle: pending → in-progress → delivered
- `OrdersScreen` supports search, filter by status, and pull-to-refresh
- `ExpandableLocation` widget renders an interactive Google Map for each delivery address
- Bulk import supported via `ImportOrdersSheet` using `file_picker`

### Suppliers & Supplies (Manager)
- `SuppliersScreen` lists all suppliers with carbon-footprint and sustainability ratings
- Drill down into `SupplierInfoScreen` to see associated materials and eco-metrics
- `SuppliesScreen` manages the raw materials catalogue with pagination

### Analytics & Insights (Manager)
- `AllInsightsScreen` aggregates production-line analytics with search and status filters
- `InsightsCubit` fetches paginated insight records and manages skeleton loading states

### AI ChatBot (Customer)
- Accessible to Customer users via a **floating AI button** in the centre of the bottom navigation bar
- `CustomerNavBar` calls `Navigator.pushNamed(context, Routes.chatBot)` when the button is tapped
- Provides an AI-powered conversational assistant to help customers track orders and get support

### Customer Screens
- **Home** — entry point for Customer role with quick access to key actions
- **Orders** (`customerOrders`) — Customers can view and track their placed orders
- **Notifications** (`customerNotifications`) — real-time push notification feed
- **Profile** (`customerProfile`) — account details, settings, and logout

### Profile (Shared)
- `ProfileScreen` fetches and displays user data using `ProfileCubit`
- Supports pull-to-refresh and graceful error handling
- Profile data is cached locally via `ProfileLocalDataSource`

---

## 5.3.5 User Interface Design

### Design System

| Token | Value |
|---|---|
| **Primary Font** | Lufga (Regular 400, Medium 500, Italic) |
| **Fallback Font** | Google Fonts (via `google_fonts`) |
| **Colour Palette** | `AppColors` — primary brand colour, white, black700 |
| **Spacing** | Utility functions `verticalSpace()` / `horizontalSpace()` |
| **Responsive Scaling** | `flutter_screenutil` — scales dimensions to screen size |

### Key UI Patterns

- **BlocBuilder** — Every screen rebuilds only the specific widget subtree that depends on a state change, avoiding full-screen re-renders.
- **Skeletonizer** — Loading skeletons are shown while async data is fetched, preserving layout stability.
- **Pull-to-Refresh** — `RefreshIndicator` is applied consistently across all list screens.
- **SafeArea** — All screens are wrapped in `SafeArea` to avoid system UI overlap.
- **Custom Stepper** — Multi-step registration uses `im_stepper` with a custom `CustomStepper` widget.
- **Slide-to-Act** — High-risk confirmation actions (e.g., status updates) use a swipe gesture to prevent accidental triggers.

### Navigation Structure

Named routing is centralised in `Routes` constants. Navigation is handled with `Navigator.pushNamed` and arguments passed as typed objects.

```
/ (splash)
├── /login
├── /signup-role
│   ├── /signup-personal-info   (Manager)
│   └── /register-customer      (Customer → chatbot)
├── /manager-home               (bottom nav: Home, Orders, Scanner, Suppliers, Supplies)
│   ├── /forecasting
│   ├── /detection
│   ├── /orders
│   ├── /scanner
│   ├── /suppliers
│   ├── /supplies
│   └── /insights
└── /customer-home              (bottom nav: Home, Orders, Notifications, Profile + floating AI)
    ├── /customer-orders
    ├── /customer-notifications
    ├── /customer-profile
    └── [floating centre button] → /chatbot
```

---

## 5.3.6 Security Features

### Authentication Security
- **JWT Tokens** are stored exclusively in `flutter_secure_storage`, which uses Android Keystore / iOS Keychain under the hood.
- All API requests include a `Bearer {token}` header injected automatically by a Dio interceptor.
- Token refresh logic is handled centrally; expired tokens trigger automatic re-authentication.

### Data Protection
- Sensitive user data (credentials, tokens) is never stored in `shared_preferences` or plain text.
- `CacheHelper` wraps `shared_preferences` for non-sensitive data such as the cached user name.
- No sensitive data is logged in production builds; `pretty_dio_logger` is configured for debug mode only.

### Platform Permissions
Runtime permissions are requested contextually using `permission_handler`:

**Android** (`AndroidManifest.xml`)
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

**iOS** (`Info.plist`)
```xml
<key>NSCameraUsageDescription</key>
<string>Camera access is required for QR code scanning and video quality detection.</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>Location is used to attach GPS coordinates to order tracking entries.</string>
```

### Input Validation
- Email validation is enforced with `email_validator` on all registration and login forms.
- OTP / PIN entry uses the `pinput` package with controlled input length and masking.

---

## 5.3.7 Build Configuration

### App Identity
| Property | Value |
|---|---|
| **App Name** | chainly |
| **Bundle ID (Android)** | `com.chainly.app` |
| **Version** | 1.0.0+1 |
| **Dart SDK** | ^3.8.1 |
| **Flutter SDK** | ^3.8.1 |

### Launcher Icons
Custom launcher icons are generated using `flutter_launcher_icons`:

```yaml
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/images/logo.png"
  adaptive_icon_background: "#FFFFFF"
  adaptive_icon_foreground: "assets/images/logo.png"
```

### Asset Bundles

| Asset Folder | Contents |
|---|---|
| `assets/images/` | General image assets including the app logo |
| `assets/images/navBar/` | Navigation bar icon images |
| `assets/icons/` | Feature and UI icons |
| `assets/icons/Shared/` | Shared role icons (Manager, Customer) |
| `assets/fonts/` | Lufga font family (Regular, Medium, Italic) |
| `assets/models/` | TFLite AI models (`carton_model.tflite`, `defect_model.tflite`) |

### Build Commands

```bash
# Development
flutter pub get
flutter run

# Release — Android APK
flutter build apk --release

# Release — Android App Bundle
flutter build appbundle --release

# Release — iOS
flutter build ipa --release

# Generate launcher icons
dart run flutter_launcher_icons
```

### Code Quality
- `flutter_lints` enforces Dart best practices as defined in `analysis_options.yaml`.
- `build_runner` is used for code generation (e.g., Mockito mocks for tests).
- Unit tests are written with `flutter_test`, `bloc_test`, and `mockito`.

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```
