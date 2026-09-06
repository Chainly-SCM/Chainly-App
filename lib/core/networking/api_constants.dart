import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  //Base URL
  static String get apiBaseUrl =>
      dotenv.env['base_url'] ?? 'https://chainly-gtchaycxejfwa0fb.southafricanorth-01.azurewebsites.net/api/';
  //================================Auth =============================//
  static const String login = "Authentication/login";
  static const String managerRegister = "Authentication/register";
  static const String forgotPassword = "Authentication/forget-password";
  static const String validateOtp = "Authentication/validate-otp";
  static const String changePassword = "Authentication/reset-password";
  static const String refreshToken = "Authentication/refreshToken";
  static const String logout = "Authentication/logout";
  static const String getManagerProfile = "Users/me";
  //=============================Customer Auth=============================//
  static const String customerRegister = "Authentication/customer/register";
  static const String getCustomerProfile = "Customers/me";

  //================================Video Prediction Feature =============================//
  static const String videoProcess = "http://20.51.117.96:8000/process-video/";
  static const String downloadVideoWithId =
      "http://20.51.117.96:8000/download-video";
  //Product Lines
  static const String getProductLines = "ProductionLines";
  static const String createProductLine = "ProductionLines";
  // store sessions id
  static const String storeSessionId =
      "Reports/store-session/:id/production-line/:productionLineId";
  //Reports
  static const String getReportsWithId =
      "https://chainly.azurewebsites.net/video-reports/:reportId";
  static const String getAllReports =
      "https://chainly.azurewebsites.net/video-reports";
  //================================Get Insights in home =============================//
  static const String getAllInsights = "Orders/summary";
  //================================Order Tracking =============================//
  static const String getOrderById =
      "Orders"; // Will be used as Orders/{orderId}
  // Note: Currently returns 405 Method Not Allowed, using fallback until endpoint is available

  //================================Forcasting Feature=============================//
  //backend endpoints
  static const String getProductByCount = "Products/top/";
  static const String getAllProducts = "Products";
  //ai endpoints
  static const String predictOneProduct =
      "https://demandforecasting.ambitioussky-2e6e4c68.eastus.azurecontainerapps.io/predict";
  //this take product id

  static const String predictMultipleProducts =
      "https://demandforecasting.ambitioussky-2e6e4c68.eastus.azurecontainerapps.io/predict-batch";

  //================================Supplies Feature=============================//
  static const String getAllMaterials = "Materials";
  static const String getMaterialById = "Materials/";
  //================================Drawer Feature=============================//
  static const String getStatusOfScanner = "Orders/statuses";
  static const String getInsightsForProductLine =
      "https://chainly.azurewebsites.net/video-reports/insights";
  static const String postScanner = "Orders/create-order-tracking";
  static const String chatbotTrackOrder = "Orders/:code/update";
  //================================Order Feature=============================//
  static const String getAllOrders = "Orders";
  static const String getCustomerOrders = "Orders/customer";
  static const String getOrderTracking = "Orders/{orderId}/tracking";
  static const String getCustomerOrderTracking =
      "Orders/{orderId}/customer/tracking";
  static const String importOrders = "Orders/import";
  //================================Suppliers Feature=============================//
  static const String getAllSuppliers = "Suppliers";
  static const String getSupplierById = "Suppliers/"; //supplierId
  static const String importSuppliers = "Suppliers/import-suppliers";
}
