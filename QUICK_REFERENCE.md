# 🚀 Quick Reference: Senior Error Handling & Flavors

## Run Commands

```bash
# Development (Full logging, 100% Sentry tracing)
flutter run --flavor development -t lib/main_development.dart

# Production (Optimized, 10% Sentry tracing, scrubbed data)
flutter run --flavor production -t lib/main.dart
```

## Configuration Files

### `.env.development`
```bash
sentryDsn=YOUR_DEV_DSN
base_url=https://dev-api.example.com
app_version=1.0.0
build_number=1
```

### `.env.production`
```bash
sentryDsn=YOUR_PROD_DSN
base_url=https://api.chainly.app
app_version=1.0.0
build_number=1
```

## Key Files

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point (production + dev) |
| `lib/core/config/flavor_config.dart` | Flavor configuration |
| `lib/core/error_handling/error_utils.dart` | Error handling utilities |
| `.env.development` | Dev environment variables |
| `.env.production` | Prod environment variables |

## Using in Code

### Check Flavor
```dart
if (FlavorConfig.instance.isDevelopment) {
  // Dev-only code
}
```

### Get Config Value
```dart
String apiUrl = FlavorConfig.instance.baseUrl;
```

### Handle Error
```dart
try {
  // code
} catch (e) {
  String message = ErrorHandler.getUserMessage(e);
  // show to user
}
```

## Sentry Dashboard Comparison

**Development**: Every error logged → Full debugging capability
**Production**: 10% sampled + filtered → Cost optimized, real issues only

## What Happens to Errors

```
Network Timeout 
├─ Development: ✅ Sent to Sentry (100%)
└─ Production: ❌ Filtered out (saved costs)

App Initialization Crash
├─ Development: ✅ Sent to Sentry (100%)
└─ Production: ✅ Always sent (critical)

API Error (5xx)
├─ Development: ✅ Sent to Sentry (100%)
└─ Production: ✅ Sent to Sentry (10% sampled)
```

## Data Privacy

✅ Headers scrubbed (Authorization, Token, Password)
✅ Cookies removed
✅ PII protection enabled
✅ GDPR compliant

## Performance Monitoring

- **Development**: 100% profiling (see everything)
- **Production**: 5% profiling (statistically representative)

## Important Notes

1. 🔐 **Never commit `.env` files with real DSNs**
2. 📊 **Check Sentry dashboard regularly**
3. 🧪 **Test error handling in development first**
4. 🚀 **Use production DSN for release builds**
5. 📱 **Verify on real devices before deploy**

## Troubleshooting

| Issue | Solution |
|-------|----------|
| No Sentry events | Check DSN in `.env` file |
| App crashes | Review AppInitializer.init() |
| Missing config | Ensure `.env` file exists |
| Too many events | Reduce `sentryTraceSampleRate` |

## Next Steps

1. ✅ Get Sentry DSN from sentry.io
2. ✅ Update `.env.development` and `.env.production`
3. ✅ Test both flavors
4. ✅ Verify Sentry integration
5. ✅ Deploy with confidence!

---

**Need more info?** See `FLAVORS_SETUP.md` or `docs/SENIOR_ERROR_HANDLING.md`
