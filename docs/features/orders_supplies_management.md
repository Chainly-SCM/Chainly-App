# Chainly App - Orders & Supplies Management Documentation

## Overview
The Orders & Supplies Management features provide comprehensive supply chain management capabilities, including order tracking, supplier management, and materials sourcing with environmental impact assessment. These features enable businesses to efficiently manage their supply chain operations while monitoring carbon footprint.

## Architecture

### Project Structure
```
lib/feature/
├── orders/
│   ├── data/
│   │   └── models/
│   │       └── order_model.dart
│   └── presentation/
│       ├── screens/
│       │   ├── filter_screen.dart
│       │   ├── orders_screen.dart
│       │   └── order_details_screen.dart
│       └── widgets/
└── Supplies/
    ├── data/
    │   ├── models/
    │   │   ├── materials/
    │   │   │   ├── material_item.dart
    │   │   │   └── material_response.dart
    │   │   └── suppliers/
    │   │       ├── supplier_item.dart
    │   │       └── supplier_response.dart
    │   └── repos/
    │       └── suppliers_repository.dart
    ├── logic/
    │   ├── all_supplies_cubit/
    │   └── supplies_cubit/
    │       ├── suppliers_cubit.dart
    │       └── suppliers_state.dart
    └── presentation/
        ├── screens/
        └── widgets/
```

## Data Models

### Order Management Models

#### OrderModel
Represents a basic order in the system:

```dart
class OrderModel {
  final String id;
  final String status;
  final String date;
}
```

**Key Properties:**
- `id`: Unique order identifier
- `status`: Current order status (pending, processing, shipped, delivered)
- `date`: Order creation or update date

### Supplies Management Models

#### MaterialItem
Represents a material with environmental impact data:

```dart
class MaterialItem {
  final int id;
  final String name;
  final String carbonFootprint;
}
```

**Key Properties:**
- `id`: Unique material identifier
- `name`: Material name/description
- `carbonFootprint`: Environmental impact measurement

#### MaterialsResponse
Handles paginated materials data:

```dart
class MaterialsResponse {
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<MaterialItem> items;
}
```

#### SupplierItem
Represents supplier information with sustainability metrics:

```dart
class SupplierItem {
  final int id;
  final String name;
  final String carbonFootprint;
}
```

**Key Properties:**
- `id`: Unique supplier identifier
- `name`: Supplier company name
- `carbonFootprint`: Supplier's environmental impact rating

## State Management

### SuppliersCubit
Main controller for supplier management operations using BLoC pattern.

**Key Properties:**
- `_currentPage`: Current pagination page
- `_totalPages`: Total number of pages
- `_suppliers`: List of loaded suppliers

#### Core Methods:

##### `loadSuppliers({materialId, page, search, sortOrder})`
Loads suppliers for a specific material with filtering and sorting:

```dart
Future<void> loadSuppliers({
  required int materialId,
  int page = 1,
  String search = '',
  String sortOrder = '',
}) async {
  try {
    emit(SuppliersLoading(oldData: _suppliers));

    final res = await repo.fetchSuppliers(
      materialId: materialId,
      pageNumber: page,
      sortOrder: sortOrder,
      search: search,
    );

    _currentPage = res.pageNumber;
    _totalPages = res.totalPages;
    _suppliers
      ..clear()
      ..addAll(res.suppliers);

    emit(SuppliersLoaded(
      data: _suppliers,
      totalPages: _totalPages,
      materialName: res.name,
      materialCarbon: res.carbonFootprint,
    ));
  } catch (e) {
    emit(SuppliersError(
      message: 'Failed to load suppliers.',
      oldData: List.unmodifiable(_suppliers),
    ));
  }
}
```

**Parameters:**
- `materialId`: Required material ID for supplier filtering
- `page`: Pagination page number (default: 1)
- `search`: Search query for supplier names
- `sortOrder`: Sorting criteria (name, carbon footprint, etc.)

### State Flow

**Suppliers States:**
- `SuppliersInitial`: Initial state
- `SuppliersLoading`: Loading suppliers (preserves old data)
- `SuppliersLoaded`: Suppliers loaded successfully
- `SuppliersError`: Error occurred (preserves old data)

## Features

### 1. Order Management

#### Order Tracking
- **Order List**: Display all orders with status
- **Order Details**: Comprehensive order information
- **Status Updates**: Real-time order status tracking
- **Order Filtering**: Filter by status, date, and other criteria

#### Order Processing
- **Status Management**: Update order statuses
- **Order History**: Complete order lifecycle tracking
- **Batch Operations**: Handle multiple orders efficiently
- **Priority Handling**: Manage urgent orders

### 2. Supplier Management

#### Supplier Directory
- **Comprehensive Listing**: All registered suppliers
- **Supplier Profiles**: Detailed supplier information
- **Performance Metrics**: Supplier reliability ratings
- **Carbon Footprint Tracking**: Environmental impact assessment

#### Supplier Search & Filtering
- **Advanced Search**: Multi-criteria supplier search
- **Material-based Filtering**: Suppliers by material capability
- **Sustainability Sorting**: Sort by environmental impact
- **Performance Ranking**: Supplier performance ordering

### 3. Materials Management

#### Material Catalog
- **Complete Inventory**: All available materials
- **Specifications**: Detailed material properties
- **Sourcing Information**: Supplier availability
- **Environmental Data**: Carbon footprint metrics

#### Sustainability Tracking
- **Carbon Footprint**: Environmental impact measurement
- **Supplier Sustainability**: Eco-friendly supplier identification
- **Impact Analysis**: Supply chain environmental assessment
- **Green Alternatives**: Sustainable material suggestions

## User Interface Components

### Orders Screens

#### OrdersScreen
- **Purpose**: Main order listing interface
- **Features**: Order grid/list view, status filters, search
- **Navigation**: Route to order details

#### OrderDetailsScreen
- **Purpose**: Detailed order information
- **Features**: Complete order data, status history, actions
- **Interactions**: Status updates, notes, communication

#### FilterScreen
- **Purpose**: Advanced order filtering
- **Features**: Multi-criteria filters, date ranges, status selection
- **Functionality**: Dynamic filter application

### Supplies Screens

#### Materials Management
- **Material Listing**: Paginated material catalog
- **Search Functionality**: Real-time material search
- **Carbon Footprint Display**: Environmental impact visualization
- **Supplier Navigation**: Route to material suppliers

#### Supplier Management
- **Supplier Directory**: Comprehensive supplier listing
- **Filtering Options**: Material-based supplier filtering
- **Sorting Capabilities**: Multiple sorting criteria
- **Performance Metrics**: Visual performance indicators

## Technical Implementation

### Pagination Strategy
- **Efficient Loading**: Load suppliers in pages
- **State Preservation**: Maintain loaded data during errors
- **Progressive Loading**: Smooth user experience
- **Memory Management**: Optimal memory usage

### Error Handling
- **Dio Error Handling**: Comprehensive network error management
- **State Preservation**: Maintain UI state during errors
- **User Feedback**: Clear error messaging
- **Recovery Mechanisms**: Automatic retry options

### Search Implementation
- **Real-time Search**: Instant search results
- **Server-side Filtering**: Efficient backend filtering
- **Search Optimization**: Debounced search requests
- **Result Highlighting**: Search term highlighting

## Performance Optimizations

### 1. Data Management
- **Lazy Loading**: Load data on demand
- **Caching Strategy**: Cache frequently accessed data
- **State Efficiency**: Minimal state updates
- **Memory Optimization**: Efficient collection management

### 2. UI Performance
- **List Virtualization**: Efficient large list rendering
- **Image Optimization**: Optimized supplier/material images
- **Smooth Animations**: Performance-conscious animations
- **Responsive Design**: Adaptive UI for different screen sizes

### 3. Network Optimization
- **Request Batching**: Combine related API calls
- **Response Caching**: Cache API responses
- **Pagination Efficiency**: Optimal page size configuration
- **Network Error Handling**: Robust connectivity management

## Environmental Impact Features

### Carbon Footprint Tracking
- **Material Impact**: Track environmental impact per material
- **Supplier Ratings**: Assess supplier sustainability
- **Total Impact**: Calculate order environmental impact
- **Trend Analysis**: Monitor sustainability improvements

### Sustainability Metrics
- **Eco-friendly Suppliers**: Identify green suppliers
- **Carbon Reduction**: Track carbon footprint reductions
- **Sustainable Alternatives**: Suggest eco-friendly options
- **Impact Reporting**: Generate sustainability reports

## Integration Points

### Backend Services
- **Orders API**: Order CRUD operations
- **Suppliers API**: Supplier management
- **Materials API**: Material catalog management
- **Analytics API**: Performance and sustainability metrics

### External Services
- **Environmental Data**: Carbon footprint calculations
- **Supplier Verification**: Third-party supplier validation
- **Logistics Integration**: Shipping and tracking services
- **Payment Processing**: Order payment handling

## Usage Examples

### Loading Suppliers for a Material
```dart
// Initialize cubit
final suppliersCubit = context.read<SuppliersCubit>();

// Load suppliers for specific material
await suppliersCubit.loadSuppliers(
  materialId: 123,
  page: 1,
  search: 'sustainable',
  sortOrder: 'carbonFootprint',
);

// Handle state changes
BlocBuilder<SuppliersCubit, SuppliersState>(
  builder: (context, state) {
    if (state is SuppliersLoaded) {
      return SuppliersList(
        suppliers: state.data,
        materialName: state.materialName,
        materialCarbon: state.materialCarbon,
      );
    } else if (state is SuppliersError) {
      return ErrorView(
        message: state.message,
        oldData: state.oldData,
      );
    }
    return LoadingView();
  },
);
```

### Order Management Workflow
```dart
// Load orders with filters
final ordersWithFilter = await loadOrders(
  status: 'pending',
  dateRange: DateRange(start: startDate, end: endDate),
  sortBy: 'priority',
);

// Update order status
await updateOrderStatus(
  orderId: 'ORDER_123',
  newStatus: 'processing',
  notes: 'Order processing started',
);
```

## Best Practices

### 1. State Management
- **Preserve Data**: Maintain data during loading states
- **Error Recovery**: Graceful error handling with data preservation
- **Performance**: Efficient state updates
- **Memory Management**: Proper resource cleanup

### 2. User Experience
- **Loading Indicators**: Clear progress feedback
- **Error Messages**: User-friendly error communication
- **Data Persistence**: Maintain user selections
- **Offline Support**: Handle connectivity issues

### 3. Sustainability
- **Environmental Awareness**: Highlight eco-friendly options
- **Impact Visibility**: Make carbon footprint visible
- **Green Alternatives**: Suggest sustainable choices
- **Progress Tracking**: Monitor sustainability improvements

This Orders & Supplies Management system provides comprehensive supply chain management with integrated sustainability tracking, enabling businesses to optimize their operations while maintaining environmental responsibility.