class ApiConstants {
  //Base URL
  static const String apiBaseUrl = "https://chainly.azurewebsites.net/api/";
  //Authentication
  static const String login = "Authentication/login";
  static const String register = "Authentication/register";
  static const String forgotPassword = "Authentication/forget-password";
  static const String resetPassword = "Authentication/reset-password";
  static const String validateOtp = "Authentication/validate-otp";

  //computer vision
  static const String videoProcess = "http://20.51.117.96:8000/process-video/";
  static const String downloadVideoWithId =
      "http://20.51.117.96:8000/download-video";
  //Product Lines
  static const String getProductLines = "ProductionLines";
  static const String createProductLine = "ProductionLines";
  // store sessions id
  static const String storeSessionId = "Reports/store-session/:id/production-line/:productionLineId";
//Reports
  static const String getReportsWithId = "Reports/:reportId";
  static const String getAllReports = "Reports?pageNumber=1&pageSize=10&startDate=&endDate=";
  static const String getreportSummary = "Reports/summary";

}
