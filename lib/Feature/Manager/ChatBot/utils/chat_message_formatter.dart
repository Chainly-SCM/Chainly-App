import 'package:chainly/Feature/Manager/Insights_At_Drawer/data/models/report_summary_model.dart';

/// Utility class for formatting chat messages and responses
class ChatMessageFormatter {
  /// Formats a defect report summary into a user-friendly message
  static String formatDefectReportSummary(ReportSummaryModel summary) {
    final defectRate = summary.totalProducts > 0
        ? ((summary.defectiveProductsCount / summary.totalProducts) * 100)
              .toStringAsFixed(1)
        : '0.0';

    return '''
🏭 **Defect Report Summary**

🏭 **Production Line ID:** ${summary.productionLineId}
📦 **Total Products:** ${summary.totalProducts}
🔴 **Defective Products:** ${summary.defectiveProductsCount}
🟢 **Non-Defective Products:** ${summary.nonDefectiveProductsCount}
📈 **Defect Rate:** $defectRate%
✅ **Success Rate:** ${(summary.successRate * 100).toStringAsFixed(1)}%

📅 **Report Period:** Last 30 days
📄 **Page:** ${summary.pageNumber} of ${summary.totalPages}''';
  }

  /// Formats a loading message for reports
  static String getReportLoadingMessage() {
    return "📊 Generating defect report summary... Please wait.";
  }

  /// Formats a loading message for order tracking
  static String getOrderLoadingMessage() {
    return "🔍 Looking up your order... Please wait.";
  }

  /// Formats an error message for reports
  static String formatReportErrorMessage(String error) {
    return "❌ Unable to generate report summary. $error";
  }

  /// Gets the welcome message for the chatbot
  static String getWelcomeMessage() {
    return "👋 Hello! I'm your Chainly assistant. How can I help you today?";
  }

  /// Gets help message explaining bot capabilities
  static String getHelpMessage() {
    return '''
I can help you with:

📦 **Order Tracking**
- Just provide your order Code number
- Or say "track my order"

📊 **Defect Reports**
- Provide a production line ID
- Or say "show defect report"

🔧 **Supplier Management**
- Say "add supplier" for assistance

What would you like to do?''';
  }

  /// Formats option selection response
  static String formatOptionResponse(String option) {
    switch (option) {
      case "Track my order":
        return "Please provide your order code  and I'll track it for you.";
      case "Show defect report summary":
        return "I'll help you generate a defect report summary. Please provide the production line ID.";
      case "Add a new supplier":
        return "I can guide you through adding a new supplier. Let me help you with that process.";
      default:
        return "I'm here to help! What would you like to do?";
    }
  }

  /// Validates and formats order Code input
  static String? validateOrderCodeInput(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) {
      return "Please enter an order code.";
    }

    final orderCode = int.tryParse(trimmed);
    if (orderCode == null) {
      return "Please enter a valid order code (numbers only).";
    }

    if (orderCode <= 0) {
      return "Order code must be a positive number.";
    }

    return null; // Valid input
  }

  /// Validates and formats production line ID input
  static String? validateProductionLineIdInput(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) {
      return "Please enter a production line ID.";
    }

    final lineId = int.tryParse(trimmed);
    if (lineId == null) {
      return "Please enter a valid production line ID (numbers only).";
    }

    if (lineId <= 0) {
      return "Production line ID must be a positive number.";
    }

    return null; // Valid input
  }
}
