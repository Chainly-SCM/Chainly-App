import 'package:chainly/Feature/Manager/ChatBot/logic/order_cubit.dart';
import 'package:chainly/Feature/Manager/Insights/logic/reports_summary/reports_summary_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Handles different types of chat messages and contexts
class ChatMessageHandler {
  static const String orderContext = 'order';
  static const String defectReportContext = 'defect_report';

  /// Handles user input based on current context
  static void handleUserMessage({
    required BuildContext context,
    required String message,
    required String? currentContext,
    required Function(String?) setContext,
    required Function(Map<String, String>) addMessage,
  }) {
    switch (currentContext) {
      case orderContext:
        _handleOrderTracking(context, message, setContext, addMessage);
        break;
      case defectReportContext:
        _handleDefectReport(context, message, setContext, addMessage);
        break;
      default:
        _handleDefaultMessage(context, message, setContext, addMessage);
    }
  }

  /// Handles order tracking messages
  static void _handleOrderTracking(
    BuildContext context,
    String message,
    Function(String?) setContext,
    Function(Map<String, String>) addMessage,
  ) {
    final codeStr = message.trim();
    if (!_isValidOrderCode(codeStr)) {
      print("🤖 [ChatMessageHandler] Invalid order code: $message");
      addMessage({
        "role": "bot",
        "text":
            "❌ Please enter a valid order ID (letters and numbers allowed). For example: 12345 or AB12CD",
      });
      setContext(null); // Reset context on error
    } else {
      print("🤖 [ChatMessageHandler] Tracking order for code: $codeStr");
      // OrderCubit.trackOrder now accepts String order codes
      context.read<OrderCubit>().trackOrder(codeStr);
      setContext(null); // Reset context after handling
    }
  }

  /// Handles defect report messages
  static void _handleDefectReport(
    BuildContext context,
    String message,
    Function(String?) setContext,
    Function(Map<String, String>) addMessage,
  ) {
    final productionLineId = int.tryParse(message.trim());
    if (productionLineId != null) {
      print(
        "🤖 [ChatMessageHandler] Fetching report for production line: $productionLineId",
      );

      // Get current date and 30 days ago for the report
      final endDate = DateTime.now();
      final startDate = endDate.subtract(const Duration(days: 30));

      final startDateStr = _formatDate(startDate);
      final endDateStr = _formatDate(endDate);

      context.read<ReportSummaryCubit>().fetchReportSummary(
        productionLineId: productionLineId,
        startDate: startDateStr,
        endDate: endDateStr,
        pageNumber: 1,
      );
      setContext(null); // Reset context
    } else {
      print("🤖 [ChatMessageHandler] Invalid production line ID: $message");
      addMessage({
        "role": "bot",
        "text":
            "❌ Please enter a valid production line ID (numbers only). For example: 1",
      });
      setContext(null); // Reset context on error
    }
  }

  /// Handles default messages (when no specific context is set)
  static void _handleDefaultMessage(
    BuildContext context,
    String message,
    Function(String?) setContext,
    Function(Map<String, String>) addMessage,
  ) {
    final codeStr = message.trim();
    if (_isValidOrderCode(codeStr)) {
      // If user enters an alphanumeric code directly, assume it's an order ID
      print("🤖 [ChatMessageHandler] Direct order tracking for ID: $codeStr");
      context.read<OrderCubit>().trackOrder(codeStr);
    } else {
      // Handle text-based queries
      final lowerMessage = message.toLowerCase().trim();
      if (_isOrderRelatedQuery(lowerMessage)) {
        addMessage({
          "role": "bot",
          "text":
              "I can help you track your order! Please provide your order ID number.",
        });
        setContext(orderContext);
      } else if (_isReportRelatedQuery(lowerMessage)) {
        addMessage({
          "role": "bot",
          "text":
              "I can generate a defect report summary for you! Please provide the production line ID.",
        });
        setContext(defectReportContext);
      } else {
        // Default response for unrecognized queries
        addMessage({
          "role": "bot",
          "text":
              "I can help you with:\n• Tracking orders (provide order ID)\n• Defect report summaries (provide production line ID)\n\nWhat would you like to do?",
        });
      }
    }
  }

  /// Validates an order code: allow letters, digits, underscore and dash.
  /// Adjust min/max length as needed. Accepts codes of length 1..64.
  static bool _isValidOrderCode(String code) {
    if (code.isEmpty) return false;
    if (code.length > 64) return false;
    final charPattern = RegExp(r'[A-Za-z0-9_-]');
    // Ensure every character is allowed
    for (final rune in code.runes) {
      final char = String.fromCharCode(rune);
      if (!charPattern.hasMatch(char)) return false;
    }
    return true;
  }

  /// Checks if the message is related to order tracking
  static bool _isOrderRelatedQuery(String message) {
    const orderKeywords = [
      'track',
      'order',
      'delivery',
      'shipping',
      'status',
      'where is my',
    ];
    return orderKeywords.any((keyword) => message.contains(keyword));
  }

  /// Checks if the message is related to defect reports
  static bool _isReportRelatedQuery(String message) {
    const reportKeywords = [
      'report',
      'defect',
      'summary',
      'production',
      'line',
      'analysis',
    ];
    return reportKeywords.any((keyword) => message.contains(keyword));
  }

  /// Formats date to YYYY-MM-DD
  static String _formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  /// Gets chat options for initial user interaction
  static List<String> getChatOptions() {
    return [
      "Track my order",
      "Show defect report summary",
      "Add a new supplier",
    ];
  }
}
