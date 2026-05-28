# Flutter Flavors Setup Guide

This project uses Flutter flavors for **Development** and **Production** environments. This setup implements senior-level error handling and Sentry integration.

## 📁 Project Structure

```
lib/
├── main.dart                 # Production entry point
├── core/
│   ├── config/
│   │   └── flavor_config.dart       # Flavor configuration
│   └── error_handling/
│       ├── error_utils.dart         # Error handling utilities
│       └── error_handling.dart       # Existing error handling
.env.development             # Development environment variables
.env.production              # Production environment variables
```

## 🚀 Running the App

### Development Flavor
```bash
flutter run --flavor development -t lib/main_development.dart
```

Or with device selection:
```bash
flutter run --flavor development -t lib/main_development.dart -d <device_id>
```

### Production Flavor
```bash
flutter run --flavor production -t lib/main.dart
```

## ⚙️ Configuration Files

### `.env.development`
- `app_name`: Chainly (Dev)
- `sentryDsn`: Development Sentry DSN
- `enable_logging`: true
- `base_url`: Development API endpoint

### `.env.production`
- `app_name`: Chainly
- `sentryDsn`: Production Sentry DSN
- `enable_logging`: false
- `base_url`: Production API endpoint

## 🛡️ Error Handling Features

### Senior-Level Implementation

1. **Flavor-Specific Error Sampling**
   - Development: 100% trace sampling (log everything)
   - Production: 10% trace sampling (reduce noise & costs)

2. **Intelligent Error Filtering**
   - Network errors are NOT sent to Sentry (expected failures)
   - Critical errors are always reported
   - Custom error severity levels

3. **Data Privacy (GDPR Compliant)**
   - Sensitive headers are scrubbed
   - Authorization tokens are removed
   - Cookies are cleaned before sending to Sentry

4. **Error Context**
   - App version tracking
   - Build number tracking
   - Environment identification
   - Flavor information

5. **User-Friendly Error Messages**
   - Network timeout: "Please check your internet connection"
   - Server error: "Server error: 500"
   - App initialization: "Failed to initialize app"

## 📝 Environment Variables

Update the `.env` files with your actual values:

```bash
# For Sentry
sentryDsn=https://your-sentry-dsn@sentry.io/project-id

# For API
base_url=https://your-api.com

# For versioning
app_version=1.0.0
build_number=1
```

## 🔍 Monitoring & Debugging

### In Development
- All errors are logged to console
- Sentry captures everything (100% sampling)
- Detailed stack traces available

### In Production
- Only critical errors are sent to Sentry
- Network errors are suppressed
- 10% performance monitoring
- Sensitive data is scrubbed

## 🎯 Best Practices

1. **Always test error scenarios in development first**
   ```bash
   flutter run --flavor development -t lib/main_development.dart
   ```

2. **Check Sentry dashboard for real errors**
   - Visit: https://sentry.io

3. **Use error context for debugging**
   ```dart
   // Sentry will automatically track:
   // - App version
   // - Build number
   // - Environment (dev/prod)
   // - Flavor info
   ```

4. **Add custom breadcrumbs for tracking**
   ```dart
   Sentry.addBreadcrumb(
     Breadcrumb(
       message: 'User logged in',
       level: SentryLevel.info,
     ),
   );
   ```

## ⚡ Performance Profiling

Production builds automatically profile 5% of sessions. This helps identify:
- UI jank
- Slow network requests
- Memory leaks
- Frame drops

## 🛠️ Troubleshooting

### Sentry DSN not configured?
- Check `.env` file exists and contains `sentryDsn`
- Ensure file path is correct
- Verify environment variable loading

### Errors not appearing in Sentry?
- Check network connectivity
- Verify DSN is correct
- Check if error is in the ignore list
- Review `beforeSend` hook logic

### App crashes on startup?
- Check `AppInitializer.init()` for exceptions
- Review app initialization logic
- Check pubspec.yaml for missing dependencies

## 📚 Resources

- [Sentry Flutter Documentation](https://docs.sentry.io/platforms/flutter/)
- [Flutter Flavors Guide](https://flutter.dev/docs/deployment/flavors)
- [runZonedGuarded Documentation](https://api.dart.dev/stable/dart-async/runZonedGuarded.html)
