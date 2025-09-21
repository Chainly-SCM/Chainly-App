# Chainly App - Scanner Feature Documentation

## Overview
The Scanner feature provides comprehensive order tracking and package scanning capabilities. It integrates QR/barcode scanning with GPS location tracking and status management to provide real-time order monitoring throughout the supply chain.

## Architecture

### Project Structure
```
lib/feature/Scanner/
├── data/
│   ├── models/
│   │   ├── create_order_tracking_request.dart
│   │   ├── create_order_tracking_response.dart
│   │   └── order_status_model.dart
│   └── repos/
│       └── orders_repository.dart
├── logic/
│   └── cubit/
│       ├── scanner_cubit.dart
│       └── scanner_state.dart
└── presentation/
    ├── screens/
    │   ├── camera_scan_screen.dart
    │   ├── location_picker_screen.dart
    │   └── scanner_screen.dart
    └── widgets/
        ├── location_button.dart
        ├── notes_field.dart
        ├── status_dropdown.dart
        └── start_scan_button.dart
```

## Data Models

### CreateOrderTrackingRequest
Represents an order tracking creation request:

```dart
class CreateOrderTrackingRequest {
  final int orderId;
  final double latitude;
  final double longitude;
  final int status;
  final String notes;
}
```

**Key Properties:**
- `orderId`: Unique identifier for the order being tracked
- `latitude`: GPS latitude coordinate
- `longitude`: GPS longitude coordinate  
- `status`: Current order status ID
- `notes`: Additional tracking notes or comments

### CreateOrderTrackingResponse
Handles the API response for order tracking creation:

```dart
class CreateOrderTrackingResponse {
  final String message;
}
```

**Features:**
- Flexible JSON parsing to handle various response formats
- Error message extraction for user feedback

### OrderStatus
Represents available order statuses:

```dart
class OrderStatus {
  final int id;
  final String name;
}
```

**Purpose:**
- Provides dropdown options for status selection
- Maps status IDs to human-readable names

## State Management

### ScannerCubit
Main business logic controller for scanner operations using BLoC pattern.

**Key Methods:**

#### `fetchStatuses()`
Loads available order statuses for the dropdown:

```dart
Future<void> fetchStatuses() async {
  emit(ScannerLoading());
  try {
    final statuses = await repository.getStatuses();
    emit(ScannerStatusesLoaded(statuses));
  } catch (e) {
    emit(ScannerError(e.toString()));
  }
}
```

#### `createOrderTracking(CreateOrderTrackingRequest request)`
Creates a new order tracking entry:

```dart
Future<void> createOrderTracking(CreateOrderTrackingRequest request) async {
  emit(ScannerCreating());
  try {
    final resp = await repository.createOrderTracking(request);
    emit(ScannerCreated(resp.message));
  } catch (e) {
    emit(ScannerError(e.toString()));
  }
}
```

#### `resetState()`
Resets the cubit to initial state for new operations.

### State Flow

**States:**
- `ScannerInitial`: Initial state
- `ScannerLoading`: Loading order statuses
- `ScannerStatusesLoaded`: Statuses loaded successfully
- `ScannerCreating`: Creating order tracking entry
- `ScannerCreated`: Tracking entry created successfully
- `ScannerError`: Error occurred during operation

## Features

### 1. QR/Barcode Scanning
- **Camera Integration**: Native camera access for scanning
- **Multiple Format Support**: QR codes, barcodes, and other formats
- **Real-time Detection**: Instant code recognition
- **Order ID Extraction**: Automatic order identification

### 2. GPS Location Tracking
- **Real-time Location**: Current GPS coordinates capture
- **Location Picker**: Interactive map for manual location selection
- **Accuracy Validation**: Location accuracy verification
- **Privacy Controls**: User permission management

### 3. Order Status Management
- **Dynamic Status Loading**: Fetch available statuses from API
- **Status Dropdown**: User-friendly status selection interface
- **Status Validation**: Ensure valid status transitions
- **Custom Status Support**: Configurable status options

### 4. Notes and Documentation
- **Free-text Notes**: Additional information capture
- **Character Validation**: Input length and format validation
- **Rich Text Support**: Formatted note entry
- **Historical Notes**: Previous entries tracking

## User Interface Components

### ScannerScreen
Main interface combining all scanner functionality:

```dart
class ScannerScreen extends StatefulWidget {
  // Manages:
  // - Location coordinates (latitude, longitude)
  // - Notes input
  // - Status selection
  // - Scan initiation
}
```

**Key State Variables:**
- `latitude`, `longitude`: GPS coordinates
- `notes`: User-entered notes
- `selectedStatus`: Chosen order status

### Widget Components

#### LocationButton
- **Purpose**: Location selection and display
- **Features**: GPS integration, manual picker, validation
- **Callback**: `onLocationPicked(lat, lng)`

#### StatusDropdown
- **Purpose**: Order status selection
- **Data Source**: Dynamic from API
- **Validation**: Required field validation

#### NotesField
- **Purpose**: Additional information capture
- **Features**: Multi-line input, character limits
- **Validation**: Optional field with format checks

#### StartScanButton
- **Purpose**: Initiate scanning process
- **Requirements**: Valid location and status
- **Navigation**: Routes to camera scanning

## Workflow Process

### 1. Initialization
```
Screen Load → Fetch Statuses → Initialize UI Components
```

### 2. Data Collection
```
Location Selection → Status Selection → Notes Entry → Validation
```

### 3. Scanning Process
```
Scan Button → Camera Screen → QR Detection → Order ID Extraction
```

### 4. Tracking Creation
```
Order ID + Location + Status + Notes → API Request → Confirmation
```

## Technical Implementation

### Location Services
- **GPS Access**: Fine location permissions
- **Location Accuracy**: High accuracy mode
- **Fallback Options**: Network-based location
- **Error Handling**: Permission denial, GPS unavailable

### Camera Integration
- **Mobile Scanner**: QR/barcode detection library
- **Permissions**: Camera access management
- **Format Support**: Multiple barcode formats
- **Performance**: Optimized scanning speed

### Data Validation
- **Required Fields**: Location and status validation
- **Format Validation**: Coordinate ranges, note length
- **Business Rules**: Valid status transitions
- **Error Messaging**: User-friendly validation feedback

## Error Handling

### Network Errors
- **Connection Issues**: Timeout and retry logic
- **API Errors**: Server response error handling
- **Offline Support**: Caching and sync capabilities

### Permission Errors
- **Camera Access**: Permission request flow
- **Location Access**: GPS permission handling
- **User Education**: Permission explanation dialogs

### Validation Errors
- **Required Fields**: Clear validation messages
- **Format Errors**: Input format guidance
- **Business Logic**: Status transition validation

## Performance Optimizations

1. **Lazy Loading**: Status data loaded on demand
2. **State Caching**: Preserve user input during navigation
3. **Efficient Scanning**: Optimized camera processing
4. **Memory Management**: Proper resource cleanup
5. **Background Processing**: Non-blocking operations

## Integration Points

### Backend Services
- **Status API**: Order status management
- **Tracking API**: Order tracking creation
- **Validation API**: Order verification

### Device Services
- **Camera Service**: QR/barcode scanning
- **Location Service**: GPS coordinate capture
- **Storage Service**: Local data caching

## Usage Example

```dart
// Initialize scanner cubit
final scannerCubit = context.read<ScannerCubit>();

// Load order statuses
await scannerCubit.fetchStatuses();

// Create tracking entry
final request = CreateOrderTrackingRequest(
  orderId: scannedOrderId,
  latitude: currentLatitude,
  longitude: currentLongitude,
  status: selectedStatus.id,
  notes: userNotes,
);

await scannerCubit.createOrderTracking(request);

// Handle state changes
BlocBuilder<ScannerCubit, ScannerState>(
  builder: (context, state) {
    if (state is ScannerCreated) {
      return SuccessMessage(message: state.message);
    } else if (state is ScannerError) {
      return ErrorMessage(error: state.message);
    }
    return ScannerInterface();
  },
);
```

## Best Practices

1. **Permission Management**: Request permissions gracefully
2. **User Feedback**: Provide clear progress indicators
3. **Data Validation**: Validate all inputs before submission
4. **Error Recovery**: Implement retry mechanisms
5. **State Management**: Preserve user data during navigation
6. **Performance**: Optimize camera and GPS usage

This Scanner feature provides comprehensive order tracking capabilities with seamless integration of QR scanning, GPS location, and status management for efficient supply chain monitoring.