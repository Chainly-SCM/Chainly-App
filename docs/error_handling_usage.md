# Error Handling — Usage Guide

> **Location:** `lib/core/error_handling/`  
> **Single import:** `import 'package:chainly/core/error_handling/error_handling.dart';`

---

## 📁 Folder Structure

```
core/error_handling/
├── error_handling.dart      ← barrel file (import this one)
├── app_error_type.dart      ← AppErrorType enum
├── error_info.dart          ← ErrorInfo data class
├── error_parser.dart        ← ErrorParser (parsing logic)
├── app_error_widget.dart    ← AppErrorWidget (UI)
├── error_snackbar.dart      ← ErrorSnackBar extension
├── chainly_error_app.dart   ← App startup crash screen
├── api_error.dart           ← ApiError model
└── api_exceptions.dart      ← ApiExceptions (Dio → ApiError)
```

---

## 1. `AppErrorWidget` — The Main Error UI

### Quick Import

```dart
import 'package:chainly/core/error_handling/error_handling.dart';
```

### 1.1 From a Cubit Error String (Most Common)

Use this in `BlocBuilder` / `BlocConsumer` when the cubit emits an error message string:

```dart
BlocBuilder<OrdersCubit, OrdersState>(
  builder: (context, state) {
    if (state is OrdersError) {
      return AppErrorWidget.fromError(
        error: state.message,
        onRetry: () => context.read<OrdersCubit>().fetchOrders(),
      );
    }
    // ... other states
  },
)
```

### 1.2 From a DioException Directly

Use when you have access to the raw `DioException` (e.g. in a repo or cubit before converting):

```dart
try {
  final response = await apiService.get('/endpoint');
} on DioException catch (e) {
  // Option A: Show widget directly
  return AppErrorWidget.fromDioException(
    error: e,
    onRetry: () => fetchData(),
  );
}
```

### 1.3 Named Factories (Known Error Type)

When you already know what kind of error happened:

```dart
// No internet
AppErrorWidget.network(
  onRetry: () => context.read<MyCubit>().reload(),
)

// Server error
AppErrorWidget.server(
  onRetry: () => context.read<MyCubit>().reload(),
)

// Not found
AppErrorWidget.notFound(
  message: 'No orders found for this date',  // optional custom message
  onRetry: () => context.read<MyCubit>().reload(),
)
```

### 1.4 Compact Mode

For inline/row layouts (e.g. inside a card or list tile):

```dart
AppErrorWidget.fromError(
  error: state.message,
  compact: true,                    // ← renders as a small row
  onRetry: () => cubit.retry(),
)

AppErrorWidget.network(compact: true)
AppErrorWidget.server(compact: true)
```

### 1.5 Full Customization

```dart
AppErrorWidget(
  title: 'Payment Failed',
  message: 'Your card was declined. Please try another card.',
  errorType: AppErrorType.server,
  showIcon: true,                    // default: true
  compact: false,                    // default: false
  onRetry: () => retryPayment(),
)
```

---

## 2. `ErrorSnackBar` — Quick Toast-style Error

Show a floating snackbar from any widget with access to `BuildContext`:

```dart
context.showErrorSnackBar('Failed to save changes');

// With retry button
context.showErrorSnackBar(
  'Failed to save changes',
  onRetry: () => saveChanges(),
);
```

---

## 3. `ErrorParser` — Parse Errors Without UI

Use when you need the parsed error info but want to handle display yourself:

```dart
// From a DioException
final info = ErrorParser.fromDioException(dioError);
print(info.title);   // "No Internet Connection"
print(info.message);  // "Please check your Wi-Fi or mobile data and try again"
print(info.type);     // AppErrorType.network

// From an HTTP status code
final info = ErrorParser.fromStatusCode(404);
// → title: "Not Found", type: AppErrorType.notFound

// From a plain string
final info = ErrorParser.fromErrorString('type int is not a subtype of String');
// → title: "Data Error", type: AppErrorType.server
```

---

## 4. `ApiExceptions` — In Cubits & Repos

Converts a `DioException` into an `ApiError` with a clean message. Use in `catch` blocks:

```dart
class OrdersCubit extends Cubit<OrdersState> {
  Future<void> fetchOrders() async {
    emit(OrdersLoading());
    try {
      final orders = await _repo.getOrders();
      emit(OrdersLoaded(orders));
    } on DioException catch (e) {
      // ✅ Converts DioException → clean user-friendly message
      emit(OrdersError(ApiExceptions.handleError(e).message));
    } catch (e) {
      // Non-Dio errors (parsing, etc.)
      emit(OrdersError(e.toString()));
    }
  }
}
```

---

## 5. `ApiError` — Error Model

Simple error class used by `ApiExceptions`:

```dart
final error = ApiError(message: 'Not found', statusCode: 404);
print(error.message);     // "Not found"
print(error.statusCode);  // 404
print(error.toString());  // "Not found" (same as message)
```

---

## 6. `AppErrorType` — Error Categories

```dart
enum AppErrorType {
  network,       // Wi-Fi off, timeout, no connection
  server,        // 500+, bad certificate, data parsing errors
  notFound,      // 404
  unauthorized,  // 401, 403
  general,       // anything else
}
```

Each type maps to a specific **icon**, **icon color**, and **background color** in `AppErrorWidget`.

| Type           | Icon                   | Color   |
|----------------|------------------------|---------|
| `network`      | `wifi_off_rounded`     | Orange  |
| `server`       | `cloud_off_rounded`    | Red     |
| `notFound`     | `search_off_rounded`   | Grey    |
| `unauthorized` | `lock_outline_rounded` | Amber   |
| `general`      | `error_outline_rounded`| Red     |

---

## 7. `ChainlyErrorApp` — Startup Crash Screen

Used only in `main.dart` when the app fails to initialize:

```dart
void main() {
  runZonedGuarded(() async {
    await AppInitializer.init();
    runApp(const ChainlyApp());
  }, (error, stack) {
    runApp(ChainlyErrorApp(error.toString()));
  });
}
```

---

## 🔄 Full Error Flow (3 Layers)

```
Layer 1: API Call
  └─ DioException thrown

Layer 2: Cubit / Repo
  └─ catch DioException
  └─ ApiExceptions.handleError(e).message
  └─ emit(ErrorState(cleanMessage))

Layer 3: UI (Screen / Widget)
  └─ BlocBuilder checks for ErrorState
  └─ AppErrorWidget.fromError(error: state.message, onRetry: ...)
  └─ Displays beautiful error with icon, message, retry button
```

---

## ✅ Do's & Don'ts

| ✅ Do | ❌ Don't |
|-------|---------|
| Use `AppErrorWidget.fromError()` in BlocBuilder | Use `Center(child: Text('Error: $msg'))` |
| Catch `DioException` separately in cubits | Catch only generic `Exception` |
| Use `ApiExceptions.handleError(e).message` | Use `e.toString()` for DioExceptions |
| Pass `onRetry` callback for retryable actions | Show errors without a way to recover |
| Use `compact: true` in tight layouts | Use full widget inside cards/list tiles |
| Import the barrel file `error_handling.dart` | Import individual files one by one |
