# ChatBot API Integration TODO

## Current Status
The ChatBot currently uses mock responses for order tracking. Here's how to implement real API integration:

## Step 1: Add API Endpoint to Constants
Add to `lib/core/networking/api_constants.dart`:
```dart
static const String getOrderById = "Orders/"; // Orders/{id}
static const String trackOrder = "Orders/{id}/tracking";
```

## Step 2: Update OrderRepository
Replace the mock implementation in `OrderRepository.updateOrder()` with:
```dart
Future<String> updateOrder(int orderId) async {
  try {
    final response = await apiService.get("${ApiConstants.getOrderById}$orderId");
    
    if (response.statusCode == 200) {
      final data = response.data;
      if (data is Map<String, dynamic>) {
        final status = data['status'] ?? 'Unknown';
        final location = data['location'] ?? 'Processing center';
        final deliveryDate = data['estimatedDelivery'] ?? 'TBD';
        
        return "📦 Order #$orderId\n"
               "Status: $status\n"
               "Location: $location\n"
               "Delivery: $deliveryDate";
      }
    }
    return "Order information retrieved successfully";
  } on DioException catch (e) {
    if (e.response?.statusCode == 404) {
      return "❌ Order #$orderId not found. Please verify the order ID.";
    }
    throw Exception(e.response?.data['message'] ?? 'Failed to track order');
  }
}
```

## Step 3: API Response Format
The backend should return JSON like:
```json
{
  "id": 12345,
  "status": "Shipped",
  "location": "Distribution Center - New York",
  "estimatedDelivery": "2025-09-26",
  "carrier": "DHL Express",
  "trackingNumber": "DHL1234567890"
}
```

## Step 4: Error Handling
The API should return appropriate HTTP status codes:
- 200: Order found
- 404: Order not found
- 400: Invalid order ID format
- 500: Server error

## Step 5: Testing
Test with different scenarios:
- Valid order IDs
- Invalid order IDs
- Network errors
- Server errors