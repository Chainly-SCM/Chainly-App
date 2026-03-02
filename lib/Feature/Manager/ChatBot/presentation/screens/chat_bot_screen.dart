import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/ChatBot/logic/order_cubit.dart';
import 'package:chainly/Feature/Manager/ChatBot/logic/order_state.dart';
import 'package:chainly/Feature/Manager/ChatBot/logic/chat_message_handler.dart';
import 'package:chainly/Feature/Manager/ChatBot/presentation/widgets/chat_header_widget.dart';
import 'package:chainly/Feature/Manager/ChatBot/presentation/widgets/chat_input_widget.dart';
import 'package:chainly/Feature/Manager/ChatBot/presentation/widgets/chat_message_widget.dart';
import 'package:chainly/Feature/Manager/ChatBot/presentation/widgets/bot_question_widget.dart';
import 'package:chainly/Feature/Manager/ChatBot/presentation/widgets/typing_indicator.dart';
import 'package:chainly/Feature/Manager/ChatBot/presentation/helpers/chat_bloc_listener_helper.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/logic/reports_summary/reports_summary_cubit.dart';

class ChatBotScreen extends StatefulWidget {
  const ChatBotScreen({super.key});

  @override
  State<ChatBotScreen> createState() => _ChatBotScreenState();
}

class _ChatBotScreenState extends State<ChatBotScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, String>> _messages = [];

  bool _isProcessingState = false;
  bool _isBotTyping = false;
  String? _currentContext;

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (!mounted) return;
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted && _scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty || !mounted) return;

    _addMessage({"role": "user", "text": text});
    _controller.clear();

    ChatMessageHandler.handleUserMessage(
      context: context,
      message: text,
      currentContext: _currentContext,
      setContext: _setContext,
      addMessage: _addMessage,
    );
  }

  void _addMessage(Map<String, String> message) {
    if (!mounted) return;
    setState(() {
      _messages.add(message);
    });
    _scrollToBottom();
  }

  void _setContext(String? context) {
    if (!mounted) return;
    setState(() {
      _currentContext = context;
    });
  }

  void _setTyping(bool typing) {
    if (!mounted) return;
    setState(() {
      _isBotTyping = typing;
    });
  }

  void _setProcessing(bool processing) {
    _isProcessingState = processing;
  }

  void _onOptionSelected(String option, String response) {
    if (!mounted) return;
    setState(() {
      _messages.add({"role": "user", "text": option});
      _messages.add({"role": "bot", "text": response});

      if (option == "Track my order") {
        _currentContext = ChatMessageHandler.orderContext;
      } else if (option == "Show defect report summary") {
        _currentContext = ChatMessageHandler.defectReportContext;
      } else {
        _currentContext = null;
      }
    });
    _scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xffB5E3DE)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const ChatHeaderWidget(),
              const SizedBox(height: 20),
              Expanded(
                child: MultiBlocListener(
                  listeners: [
                    BlocListener<OrderCubit, OrderState>(
                      listener: (context, state) {
                        ChatBlocListenerHelper.handleOrderState(
                          state,
                          _addMessage,
                          _setTyping,
                          _isProcessingState,
                          _setProcessing,
                        );
                      },
                    ),
                    BlocListener<ReportSummaryCubit, ReportSummaryState>(
                      listener: (context, state) {
                        ChatBlocListenerHelper.handleReportState(
                          state,
                          _addMessage,
                          _isProcessingState,
                          _setProcessing,
                        );
                      },
                    ),
                  ],
                  child: ListView(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    children: [
                      if (_messages.isEmpty) _buildEmptyState(),
                      if (_messages.isEmpty)
                        BotQuestionWidget(onOptionSelected: _onOptionSelected),
                      if (_messages.isNotEmpty) ...[
                        const SizedBox(height: 15),
                        for (var msg in _messages)
                          ChatMessageWidget(
                            text: msg["text"] ?? "",
                            isUser: msg["role"] == "user",
                          ),
                      ],
                      if (_isBotTyping) const TypingIndicator(),
                    ],
                  ),
                ),
              ),
              ChatInputWidget(
                controller: _controller,
                currentContext: _currentContext,
                onSend: _sendMessage,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Text(
        "Chatbot \nConversation",
        style: AppTextStyles.fontH3(fontSize: 25, color: AppColors.black800),
      ),
    );
  }
}
