# Senior-Level Flutter Error Handling & Flavors Implementation

## 📚 Overview

This document explains the senior-level error handling and flavor setup implemented in your Chainly project.

---

## 🎯 What Was Implemented

### 1. **Flavor Configuration System**
**File**: `lib/core/config/flavor_config.dart`

- ✅ Development and Production flavors
- ✅ Environment-specific configuration
- ✅ Flavor-based sampling rates for Sentry
- ✅ Logging control per environment
- ✅ API endpoint switching

**Key Benefits:**
```dart
// Easy flavor checking
if (FlavorConfig.instance.isDevelopment) {
  // Dev-only code
}

// Get config values
String apiUrl = FlavorConfig.instance.baseUrl;
```

---

### 2. **Smart Error Handler**
**File**: `lib/core/error_handling/error_utils.dart`

#### Error Classification
```dart
// Identifies expected vs critical errors
ErrorHandler.isExpectedError(error);      // Network timeouts, etc.
ErrorHandler.isCriticalError(error);      // Initialization failures
ErrorHandler.getErrorSeverity(error);     // 'fatal' | 'error' | 'info'
```

#### User-Friendly Messages
```dart
// Transforms technical errors into user-friendly text
ErrorHandler.getUserMessage(error)
// Output: "Connection timeout. Please check your internet connection."
```

#### Expected Errors (NOT sent to Sentry)
- Network timeouts
- Socket exceptions
- HTTP exceptions
- DioException connection errors

#### Critical Errors (Always sent to Sentry)
- App initialization failures
- Any other runtime exceptions

---

### 3. **Advanced Error Handling in main.dart**

#### Production Entry Point
```dart
void main() => mainCommon(FlavorConfig.production());
```
- Loads `.env.production`
- 10% trace sampling (cost-effective)
- 5% profiling (performance data)
- No detailed logging
- Scrubbed sensitive data

#### Development Entry Point
```dart
void mainDevelopment() => mainCommon(FlavorConfig.development());
```
- Loads `.env.development`
- 100% trace sampling (catch everything)
- 100% profiling (see all performance issues)
- Detailed logging enabled
- Full error details

#### Core Features

**1. Environment Loading**
```dart
// Automatically loads the correct .env file
await _loadEnvironment(flavorConfig);
```

**2. Sentry Initialization with Smart Configuration**
```dart
options.tracesSampleRate = flavorConfig.sentryTraceSampleRate;
options.profilesSampleRate = flavorConfig.sentryProfileSampleRate;
options.environment = flavorConfig.environment;
options.release = dotenv.env['app_version'];
options.dist = dotenv.env['build_number'];
```

**3. Before Send Hook (GDPR Compliant)**
```dart
options.beforeSend = (event, hint) {
  // Filter expected errors
  // Scrub sensitive data (headers, cookies, tokens)
  // Return null to skip sending
};
```

**4. Error Filtering in Production**
```dart
if (flavorConfig.isProduction) {
  options.ignoreErrors.addAll([
    'NetworkException',
    'SocketException',
    'TimeoutException',
  ]);
}
```

**5. Zone Error Handling with Context**
```dart
runZonedGuarded(
  () async { /* app init */ },
  (error, stackTrace) {
    // Smart error routing
    if (!ErrorHandler.isExpectedError(error)) {
      Sentry.captureException(error, 
        hint: Hint.withMap({
          'severity': ErrorHandler.getErrorSeverity(error),
          'flavor': FlavorConfig.instance.environment,
        })
      );
    }
  },
);
```

---

## 🚀 Comparison: Junior vs Senior Approach

| Aspect | Junior | Senior (This Project) |
|--------|--------|---|
| **Error Logging** | All errors to console | Smart filtering + context |
| **Sentry Integration** | Send everything | Sample intelligently |
| **Data Privacy** | Not considered | GDPR compliant (headers scrubbed) |
| **Performance** | No tracking | Selective profiling |
| **User Experience** | Technical errors shown | User-friendly messages |
| **Debugging** | Limited context | Rich with flavor info |
| **Cost** | High (all events tracked) | Optimized (selective sampling) |
| **Production Ready** | No | Yes |

---

## 📊 Sentry Behavior by Environment

### Development (`sentryTraceSampleRate: 1.0`)
```
📊 Sentry receives: 100% of events
├─ All traces
├─ All profiling data
├─ Network errors included
└─ Full debugging info
```

### Production (`sentryTraceSampleRate: 0.1`)
```
📊 Sentry receives: 10% of events
├─ Only 10% of traces (statistically representative)
├─ 5% profiling data
├─ Network errors EXCLUDED
└─ Sensitive data SCRUBBED
```

**Cost Impact**: ~90% reduction in Sentry events in production.

---

## 🔐 Security & Privacy Features

### 1. Automatic Header Scrubbing
```dart
// Removes these headers before sending to Sentry:
- Authorization
- Token
- Password
- Any header containing sensitive keywords
```

### 2. Breadcrumb Cleaning
```dart
// Removes breadcrumbs containing:
- password
- token
- Any custom sensitive data
```

### 3. GDPR Compliance
```dart
// In production:
options.sendDefaultPii = false;  // Don't send PII
```

---

## 🛠️ Environment Variables

Create or update these files:

### `.env.development`
```bash
app_name=Chainly (Dev)
app_environment=development
app_version=1.0.0
build_number=1
sentryDsn=https://your-dev-dsn@sentry.io/123456
base_url=https://dev-api.example.com
enable_logging=true
enable_analytics=true
```

### `.env.production`
```bash
app_name=Chainly
app_environment=production
app_version=1.0.0
build_number=1
sentryDsn=https://your-prod-dsn@sentry.io/654321
base_url=https://api.chainly.app
enable_logging=false
enable_analytics=true
```

---

## 🎮 How to Use

### Running Development Build
```bash
# With proper error handling & 100% Sentry logging
flutter run --flavor development -t lib/main_development.dart
```

### Running Production Build
```bash
# Optimized with smart error filtering & reduced Sentry events
flutter run --flavor production -t lib/main.dart
```

### Accessing Flavor Config in Code
```dart
import 'package:chainly/core/config/flavor_config.dart';

// Check flavor
if (FlavorConfig.instance.isDevelopment) {
  print('Running in development mode');
}

// Use config
String apiUrl = FlavorConfig.instance.baseUrl;
double samplingRate = FlavorConfig.instance.sentryTraceSampleRate;

// Use in API client
final dio = Dio(BaseOptions(
  baseUrl: FlavorConfig.instance.baseUrl,
));
```

### Accessing Error Handler
```dart
import 'package:chainly/core/error_handling/error_utils.dart';

try {
  // Your code
} catch (e, stackTrace) {
  // Get user-friendly message
  String message = ErrorHandler.getUserMessage(e);
  
  // Check if it's expected
  if (!ErrorHandler.isExpectedError(e)) {
    Sentry.captureException(e, stackTrace: stackTrace);
  }
}
```

---

## 📈 Monitoring Checklist

- [ ] Sentry project created and DSN configured
- [ ] `.env.development` and `.env.production` created
- [ ] Tested error logging in development
- [ ] Verified sensitive data scrubbing in Sentry
- [ ] Checked production sampling rates
- [ ] Tested app initialization error handling
- [ ] Verified network error filtering
- [ ] Configured custom breadcrumbs for key events

---

## 🐛 Troubleshooting

### Sentry not receiving events?
1. Check DSN is correct: `sentryDsn` in `.env` file
2. Verify network connectivity
3. Check if error is in ignore list
4. Review `beforeSend` hook

### App crashes on startup?
1. Review `AppInitializer.init()` code
2. Check all required packages are installed
3. Verify `.env` file exists

### Too many/few events in Sentry?
1. Adjust `sentryTraceSampleRate` in `flavor_config.dart`
2. Check `beforeSend` filtering logic
3. Review `ignoreErrors` list

### Sensitive data appearing in Sentry?
1. Review `_scrubbingSensitiveData()` function
2. Add custom header filtering if needed
3. Verify `sendDefaultPii = false`

---

## 🎓 Learning Resources

- **Sentry Flutter Docs**: https://docs.sentry.io/platforms/flutter/
- **Flutter Flavors**: https://flutter.dev/docs/deployment/flavors
- **runZonedGuarded**: https://api.dart.dev/stable/dart-async/runZonedGuarded.html
- **Dart Error Handling**: https://dart.dev/guides/libraries/futures-error-handling

---

## ✨ Best Practices Going Forward

1. **Always test error scenarios in development first**
2. **Add breadcrumbs for important user actions**
3. **Use error context for debugging**
4. **Keep `.env` files out of version control**
5. **Monitor Sentry dashboard regularly**
6. **Update app version when releasing**
7. **Test flavor switching during development**

---

## 📝 Summary

This implementation provides:
- ✅ Professional error handling
- ✅ Cost-effective Sentry usage
- ✅ GDPR-compliant data handling
- ✅ Environment-specific configuration
- ✅ Developer-friendly debugging
- ✅ Production-ready stability

**Result**: Enterprise-grade error handling that catches real issues while filtering noise and protecting user privacy.
