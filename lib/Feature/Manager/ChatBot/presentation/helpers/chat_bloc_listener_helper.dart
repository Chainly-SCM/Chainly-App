import 'package:chainly/Feature/Manager/ChatBot/logic/order_state.dart';
import 'package:chainly/Feature/Manager/ChatBot/utils/chat_message_formatter.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/logic/reports_summary/reports_summary_cubit.dart';

class ChatBlocListenerHelper {
  static void handleOrderState(
    OrderState state,
    Function(Map<String, String>) addMessage,
    Function(bool) setTyping,
    bool isProcessing,
    Function(bool) setProcessing,
  ) {
    if (isProcessing) return;

    setProcessing(true);

    try {
      if (state is OrderLoading) {
        setTyping(true);
      } else {
        setTyping(false);

        if (state is OrderLoadedMessage) {
          addMessage({"role": "bot", "text": state.message});
        } else if (state is OrderError) {
          addMessage({"role": "bot", "text": state.message});
        }
      }
    } finally {
      setProcessing(false);
    }
  }

  static void handleReportState(
    ReportSummaryState state,
    Function(Map<String, String>) addMessage,
    bool isProcessing,
    Function(bool) setProcessing,
  ) {
    if (isProcessing) return;

    setProcessing(true);

    try {
      if (state is ReportSummaryLoaded) {
        final message = ChatMessageFormatter.formatDefectReportSummary(
          state.summary,
        );
        addMessage({"role": "bot", "text": message});
      } else if (state is ReportSummaryError) {
        final message = ChatMessageFormatter.formatReportErrorMessage(
          state.message,
        );
        addMessage({"role": "bot", "text": message});
      } else if (state is ReportSummaryLoading) {
        final message = ChatMessageFormatter.getReportLoadingMessage();
        addMessage({"role": "bot", "text": message});
      }
    } finally {
      setProcessing(false);
    }
  }
}
