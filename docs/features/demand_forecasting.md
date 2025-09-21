# Chainly App - Demand Forecasting Feature Documentation

## Overview
The Demand Forecasting feature is a core component of the Chainly App that provides AI-powered predictions for product demand changes. This feature helps businesses make informed decisions about inventory management and supply chain optimization.

## Architecture

### Project Structure
```
lib/feature/home/
├── data/
│   ├── models/
│   │   ├── insights/
│   │   └── prediction/
│   │       ├── prediction_model.dart
│   │       └── product_model.dart
│   └── repos/
│       └── forecasting_repo.dart
├── logic/
│   ├── forecasting_cubit/
│   │   ├── forecasting_cubit.dart
│   │   └── forecasting_state.dart
│   └── insights_cubit.dart/
└── presentation/
    ├── screens/
    └── widgets/
```

## Data Models

### PredictionResponse
Represents the AI model's prediction for a specific product:

```dart
class PredictionResponse {
  final int product_id;
  final double predicted_change_percentage;
  final String prediction_date;
}
```

**Properties:**
- `product_id`: Unique identifier for the product
- `predicted_change_percentage`: The predicted percentage change in demand
- `prediction_date`: When the prediction was generated

### ProductModel
Represents a product in the system:

```dart
class ProductModel {
  final int id;
  final String name;
  final int stock;
}
```

**Properties:**
- `id`: Unique product identifier
- `name`: Product name
- `stock`: Current stock level

### ProductsResponse
Handles paginated product responses:

```dart
class ProductsResponse {
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<ProductModel> items;
}
```

## State Management

### ForecastingCubit
The main business logic controller for demand forecasting using the BLoC pattern.

**Key Methods:**

#### `getTopProducts(int count)`
Fetches the top performing products for quick insights.

```dart
Future<void> getTopProducts(int count) async {
  emit(LoadingProducts());
  try {
    products = await repo.getTopProducts(count);
    emit(ProductsLoaded(products));
  } catch (e) {
    emit(ProductsError(e.toString()));
  }
}
```

#### `getAllProducts({pageNumber, pageSize, search})`
Implements paginated product loading with search functionality.

**Parameters:**
- `pageNumber`: Current page (default: 1)
- `pageSize`: Items per page (default: 10)
- `search`: Search query string

#### `predictOneProduct(String id)`
Generates AI-powered demand predictions for a specific product.

```dart
Future<void> predictOneProduct(String id) async {
  emit(LoadingPrediction(products: products, productId: id));
  
  try {
    final prediction = await repo.predictOneProduct(id);
    _predictions[id] = prediction;
    
    emit(PredictionLoaded(
      prediction: prediction,
      products: products,
      productId: id,
    ));
  } catch (e) {
    emit(PredictionError(
      message: e.toString(),
      products: products,
      productId: id,
    ));
  }
}
```

### States

**Loading States:**
- `LoadingProducts`: Initial product loading
- `LoadingMoreProducts`: Pagination loading
- `LoadingPrediction`: AI prediction processing

**Success States:**
- `ProductsLoaded`: Products successfully loaded
- `PaginatedProductsLoaded`: Paginated results loaded
- `PredictionLoaded`: Prediction generated successfully

**Error States:**
- `ProductsError`: Product loading failed
- `PredictionError`: Prediction generation failed

## Features

### 1. Product Management
- **Paginated Product List**: Efficient loading of large product catalogs
- **Search Functionality**: Real-time product search
- **Top Products**: Quick access to best-performing items

### 2. AI-Powered Predictions
- **Demand Forecasting**: ML-based demand change predictions
- **Percentage Change Analysis**: Quantified demand fluctuations
- **Historical Tracking**: Prediction caching for performance

### 3. Real-time Updates
- **State Management**: Reactive UI updates using BLoC
- **Error Handling**: Comprehensive error states
- **Loading Indicators**: User feedback during processing

## Data Flow

1. **User Interaction**: User selects product or requests predictions
2. **Cubit Processing**: ForecastingCubit handles the request
3. **Repository Layer**: ForecastingRepo communicates with API
4. **State Emission**: New state emitted to UI
5. **UI Update**: Presentation layer reacts to state changes

## API Integration

The forecasting feature integrates with backend AI services through:
- **Product Endpoints**: CRUD operations for products
- **Prediction API**: ML model integration for demand forecasting
- **Analytics Endpoints**: Historical data and insights

## Performance Optimizations

1. **Pagination**: Efficient large dataset handling
2. **Caching**: Prediction results cached locally
3. **State Preservation**: Maintains UI state during navigation
4. **Lazy Loading**: Products loaded on demand

## Error Handling

The system implements comprehensive error handling:
- **Network Errors**: Connection and timeout handling
- **API Errors**: Server response error management
- **Validation Errors**: Input validation and user feedback
- **State Recovery**: Graceful error state recovery

## Usage Example

```dart
// Initialize cubit
final forecastingCubit = context.read<ForecastingCubit>();

// Load products with pagination
await forecastingCubit.getAllProducts(
  pageNumber: 1,
  pageSize: 20,
  search: 'electronics'
);

// Generate prediction for specific product
await forecastingCubit.predictOneProduct('product_id_123');

// Access cached prediction
final prediction = forecastingCubit.getPredictionForProduct('product_id_123');
```

This demand forecasting feature provides businesses with powerful AI-driven insights to optimize their supply chain and inventory management decisions.
