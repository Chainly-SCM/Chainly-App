# ChatBot Feature - Refactored

This document outlines the refactored ChatBot feature with improved structure, real API integration, and better maintainability.

## Overview

The ChatBot feature has been completely refactored to:
- Use actual API responses instead of mock data
- Improve code organization and readability
- Better error handling and user feedback
- Cleaner separation of concerns

## Architecture

### Models
- **OrderTrackingModel**: Comprehensive model for order tracking data with user-friendly message formatting
- **OrderModel**: Deprecated, use OrderTrackingModel instead

### Repository Layer
- **OrderRepository**: 
  - `trackOrderById(int orderId)`: Main method for order tracking using real API
  - Custom exception handling for better error messages
  - Proper API integration with Orders/{orderId} endpoint

### Business Logic
- **OrderCubit**: 
  - `trackOrder(int orderId)`: Updated method using new repository
  - Better state management and error handling

### Utilities
- **ChatMessageHandler**: Centralized message processing logic
  - Handles different conversation contexts (order tracking, defect reports)
  - Smart message parsing and validation
  - Context management

- **ChatMessageFormatter**: Standardized message formatting
  - Consistent UI messages across the app
  - User-friendly error messages
  - Structured report formatting

### Presentation Layer
- **ChatBotScreen**: Simplified and cleaner UI logic
  - Uses handler and formatter utilities
  - Better state management
  - Improved user experience

## Features

### Order Tracking
1. **Real API Integration**: Uses actual `Orders/{orderId}` endpoint
2. **Rich Response Data**: Shows status, location, delivery info, tracking number, etc.
3. **Smart Input Validation**: Validates order IDs with helpful error messages
4. **Better Error Handling**: Specific error messages for different scenarios

### Defect Reports
1. **Production Line Reports**: Generate summaries for specific production lines
2. **Formatted Output**: Clean, structured report display
3. **Date Range Support**: Automatic 30-day reporting period

### Context Management
1. **Conversation Context**: Maintains context for multi-step conversations
2. **Smart Parsing**: Automatically detects intent from user messages
3. **Context Reset**: Proper cleanup after completing operations

## API Integration

### Endpoints Used
- `GET Orders/{orderId}` - Order tracking
- `GET Reports/summary` - Defect report summaries
- `GET Orders/statuses` - Order status options

### Error Handling
- **404**: Order not found
- **400**: Invalid order ID format
- **500**: Server errors
- **Network**: Connection issues

## Usage Examples

### Order Tracking
```dart
// Direct order ID input
User: "12345"
Bot: "📦 Order #12345 found!\nStatus: Shipped\n📍 Current location: Distribution center\n🚚 Estimated delivery: Tomorrow"

// Natural language
User: "track my order"
Bot: "📦 Great! Please provide your order ID number and I'll track it for you."
User: "12345"
Bot: [Order details]
```

### Defect Reports
```dart
User: "Show defect report summary"
Bot: "📊 I'll help you generate a defect report summary. Please provide the production line ID."
User: "1"
Bot: [Formatted defect report]
```

## Code Structure

```
lib/feature/ChatBot/
├── data/
│   ├── models/
│   │   ├── order_tracking_model.dart      # New comprehensive model
│   │   ├── order_model.dart               # Deprecated
│   │   └── chat_history.dart              # Chat session storage
│   └── repos/
│       └── order_repository.dart          # Real API integration
├── logic/
│   ├── order_cubit.dart                   # Updated business logic
│   ├── order_state.dart                   # State definitions
│   └── chat_message_handler.dart          # New: Message processing
├── utils/
│   └── chat_message_formatter.dart        # New: Message formatting
└── presentation/
    └── screens/
        ├── chat_bot_screen.dart           # Refactored UI
        ├── chat_history_screen.dart       # Chat history
        └── chat_detail_screen.dart        # Individual chat view
```

## Benefits of Refactoring

1. **Real Data**: No more mock responses, uses actual API data
2. **Better UX**: More informative and user-friendly messages
3. **Maintainable**: Clear separation of concerns and single responsibility
4. **Extensible**: Easy to add new conversation types and features
5. **Testable**: Each component can be tested independently
6. **Error Resilient**: Comprehensive error handling with specific messages

## Migration Notes

- Old `updateOrder()` method is deprecated, use `trackOrder()` instead
- `OrderModel` is deprecated, use `OrderTrackingModel` instead
- All message formatting is now centralized in `ChatMessageFormatter`
- Context handling is now managed by `ChatMessageHandler`

## Future Enhancements

1. **Chat History Persistence**: Save chat sessions to local storage or server
2. **Voice Input**: Add speech-to-text capabilities
3. **Rich Media**: Support for images, files, and interactive elements
4. **AI Integration**: Natural language processing for better intent recognition
5. **Multi-language**: Support for multiple languages
6. **Push Notifications**: Order status updates via notifications