import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/ChatBot/logic/order_cubit.dart';
import 'package:chainly/feature/ChatBot/logic/order_state.dart';
import 'package:chainly/feature/ChatBot/presentation/screens/chat_history_screen.dart';
import 'package:chainly/feature/Insights/logic/reports_summary/reports_summary_cubit.dart';

class ChatBotScreen extends StatefulWidget {
  const ChatBotScreen({super.key});

  @override
  State<ChatBotScreen> createState() => _ChatBotScreenState();
}

class _ChatBotScreenState extends State<ChatBotScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, String>> _messages = [];

  bool _isProcessingState = false; // Guard against concurrent state processing
  String?
  _currentContext; // Track what user is trying to do: 'order', 'defect_report', null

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

    print("🤖 [ChatBotScreen] User sent message: $text");

    if (mounted) {
      setState(() {
        _messages.add({"role": "user", "text": text});
      });
    }
    _controller.clear();
    _scrollToBottom();

    // Handle based on current context
    if (_currentContext == 'order') {
      _handleOrderTracking(text);
    } else if (_currentContext == 'defect_report') {
      _handleDefectReport(text);
    } else {
      // Default behavior - check if it's a number for order tracking
      final orderId = int.tryParse(text);
      if (orderId != null) {
        print("🤖 [ChatBotScreen] Parsed order ID: $orderId, calling cubit...");
        context.read<OrderCubit>().updateOrder(orderId);
      } else {
        print("🤖 [ChatBotScreen] Invalid input: $text");
        if (mounted) {
          setState(() {
            _messages.add({
              "role": "bot",
              "text":
                  "❌ Please select an option from the menu above or enter a valid order ID.",
            });
          });
          _scrollToBottom();
        }
      }
    }
  }

  void _handleOrderTracking(String text) {
    final orderId = int.tryParse(text);
    if (orderId != null) {
      print("🤖 [ChatBotScreen] Parsed order ID: $orderId, calling cubit...");
      context.read<OrderCubit>().updateOrder(orderId);
      _currentContext = null; // Reset context
    } else {
      print("🤖 [ChatBotScreen] Invalid order ID format: $text");
      if (mounted) {
        setState(() {
          _messages.add({
            "role": "bot",
            "text":
                "❌ Please enter a valid order ID (numbers only). For example: 12345",
          });
        });
        _scrollToBottom();
      }
    }
  }

  void _handleDefectReport(String text) {
    final productionLineId = int.tryParse(text);
    if (productionLineId != null) {
      print("🤖 [ChatBotScreen] Parsed production line ID: $productionLineId");

      // Get current date and 30 days ago for the report
      final endDate = DateTime.now();
      final startDate = endDate.subtract(const Duration(days: 30));

      final startDateStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      context.read<ReportSummaryCubit>().fetchReportSummary(
        productionLineId: productionLineId,
        startDate: startDateStr,
        endDate: endDateStr,
      );
      _currentContext = null; // Reset context
    } else {
      print("🤖 [ChatBotScreen] Invalid production line ID format: $text");
      if (mounted) {
        setState(() {
          _messages.add({
            "role": "bot",
            "text":
                "❌ Please enter a valid production line ID (numbers only). For example: 1",
          });
        });
        _scrollToBottom();
      }
    }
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
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (Navigator.canPop(context)) {
                          Navigator.pop(context);
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xffDAF1EE),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: const EdgeInsets.all(8),
                        child: const Icon(
                          Icons.arrow_back,
                          color: AppColors.primary,
                          size: 22,
                        ),
                      ),
                    ),
                    const Text(
                      "Chatbot",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                        color: AppColors.primary,
                      ),
                    ),
                    GestureDetector(
                      onTap: () async {
                        try {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ChatHistoryScreen(),
                            ),
                          );
                        } catch (e) {
                          print("Navigation error: $e");
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xffDAF1EE),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: const EdgeInsets.all(8),
                        child: const Icon(
                          Icons.history,
                          size: 22,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Messages
              Expanded(
                child: MultiBlocListener(
                  listeners: [
                    BlocListener<OrderCubit, OrderState>(
                      listener: (context, state) {
                        if (_isProcessingState) {
                          print(
                            "🤖 [ChatBotScreen] Skipping order state processing - already processing",
                          );
                          return;
                        }

                        _isProcessingState = true;
                        print(
                          "🤖 [ChatBotScreen] Order state changed: ${state.runtimeType}",
                        );

                        try {
                          if (state is OrderLoadedMessage) {
                            print(
                              "[ChatBotScreen] Adding bot SUCCESS message: ${state.message}",
                            );
                            if (mounted) {
                              setState(() {
                                _messages.add({
                                  "role": "bot",
                                  "text": state.message,
                                });
                              });
                              _scrollToBottom();
                            }
                          } else if (state is OrderError) {
                            print(
                              "[ChatBotScreen] Adding bot ERROR message: ${state.message}",
                            );
                            if (mounted) {
                              setState(() {
                                _messages.add({
                                  "role": "bot",
                                  "text": state.message,
                                });
                              });
                              _scrollToBottom();
                            }
                          } else if (state is OrderLoading) {
                            print("[ChatBotScreen] Order loading...");
                            // Don't add loading message to avoid duplicates
                          }
                        } finally {
                          _isProcessingState = false;
                        }
                      },
                    ),
                    BlocListener<ReportSummaryCubit, ReportSummaryState>(
                      listener: (context, state) {
                        if (_isProcessingState) {
                          print(
                            "🤖 [ChatBotScreen] Skipping report state processing - already processing",
                          );
                          return;
                        }

                        _isProcessingState = true;
                        print(
                          "🤖 [ChatBotScreen] Report state changed: ${state.runtimeType}",
                        );

                        try {
                          if (state is ReportSummaryLoaded) {
                            final summary = state.summary;
                            final defectRate = (summary.defectRate * 100)
                                .toStringAsFixed(1);
                            final message =
                                '''📊 **Defect Report Summary**

🏭 **Production Line ID:** ${summary.productionLineId}
📦 **Total Products:** ${summary.totalProducts}
🔴 **Defective Products:** ${summary.defectiveProductsCount}
🟢 **Non-Defective Products:** ${summary.nonDefectiveProductsCount}
📈 **Defect Rate:** $defectRate%
✅ **Success Rate:** ${(summary.successRate * 100).toStringAsFixed(1)}%

📅 **Report Period:** Last 30 days
📄 **Page:** ${summary.pageNumber} of ${summary.totalPages}''';

                            print(
                              "[ChatBotScreen] Adding defect report summary",
                            );
                            if (mounted) {
                              setState(() {
                                _messages.add({"role": "bot", "text": message});
                              });
                              _scrollToBottom();
                            }
                          } else if (state is ReportSummaryError) {
                            print(
                              "[ChatBotScreen] Adding report ERROR message: ${state.message}",
                            );
                            if (mounted) {
                              setState(() {
                                _messages.add({
                                  "role": "bot",
                                  "text":
                                      "❌ Error getting defect report: ${state.message}",
                                });
                              });
                              _scrollToBottom();
                            }
                          } else if (state is ReportSummaryLoading) {
                            print("[ChatBotScreen] Report loading...");
                            if (mounted) {
                              setState(() {
                                _messages.add({
                                  "role": "bot",
                                  "text":
                                      "🔄 Fetching defect report summary...",
                                });
                              });
                              _scrollToBottom();
                            }
                          }
                        } finally {
                          _isProcessingState = false;
                        }
                      },
                    ),
                  ],
                  child: BlocBuilder<OrderCubit, OrderState>(
                    builder: (context, state) {
                      return ListView(
                        controller: _scrollController,
                        padding: const EdgeInsets.all(16),
                        children: [
                          if (_messages.isEmpty)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 80),
                              child: Text(
                                "Chatbot \nConversation",
                                style: const TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          _botQuestion(),
                          if (_messages.isNotEmpty) const SizedBox(height: 15),
                          for (var msg in _messages)
                            msg["role"] == "user"
                                ? _userMessage(msg["text"] ?? "")
                                : _botMessage(msg["text"] ?? ""),
                        ],
                      );
                    },
                  ),
                ),
              ),

              // Input Field
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          decoration: InputDecoration(
                            hintText: _currentContext == 'order'
                                ? "Enter order ID..."
                                : _currentContext == 'defect_report'
                                ? "Enter production line ID..."
                                : "Type a message...",
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.mic_none_outlined,
                          color: Colors.grey,
                        ),
                      ),
                      GestureDetector(
                        onTap: _sendMessage,
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Color(0xffDAF1EE),
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(8),
                          child: Image.asset(
                            AppImages.send,
                            width: 25,
                            height: 25,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _botQuestion() {
    final options = [
      "Track my order",
      "Show defect report summary",
      "Add a new supplier",
    ];
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _botIcon(),
        const SizedBox(width: 8),
        Flexible(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "How can I help you today?",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: options.map((opt) {
                    return GestureDetector(
                      onTap: () {
                        if (!mounted) return;

                        setState(() {
                          _messages.add({"role": "user", "text": opt});
                          if (opt == "Track my order") {
                            _messages.add({
                              "role": "bot",
                              "text": "Please insert the order code",
                            });
                            _currentContext = 'order';
                          } else if (opt == "Show defect report summary") {
                            _messages.add({
                              "role": "bot",
                              "text":
                                  "Please provide the production line ID to get the defect report summary for the last 30 days",
                            });
                            _currentContext = 'defect_report';
                          } else if (opt == "Add a new supplier") {
                            _messages.add({
                              "role": "bot",
                              "text":
                                  "This feature is coming soon! We're working on supplier management functionality.",
                            });
                            _currentContext = null;
                          }
                        });
                        _scrollToBottom();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(opt, style: const TextStyle(fontSize: 13)),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _userMessage(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xff2bb9a3),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(text, style: const TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 6),
          CircleAvatar(
            backgroundColor: const Color(0xff2bb9a3),
            radius: 18,
            child: Image.asset(AppImages.person, width: 22, height: 22),
          ),
        ],
      ),
    );
  }

  Widget _botMessage(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _botIcon(),
          const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: _buildFormattedText(text),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormattedText(String text) {
    // If text contains report summary, format it nicely
    if (text.contains('Defect Report Summary')) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '📊 Defect Report Summary',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xff2bb9a3),
            ),
          ),
          const SizedBox(height: 12),
          ...text
              .split('\n')
              .skip(2) // Skip the header line and empty line
              .where((line) => line.trim().isNotEmpty)
              .map((line) {
                if (line.startsWith('🏭') ||
                    line.startsWith('📦') ||
                    line.startsWith('🔴') ||
                    line.startsWith('🟢') ||
                    line.startsWith('📈') ||
                    line.startsWith('✅') ||
                    line.startsWith('📅') ||
                    line.startsWith('📄')) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      line.trim(),
                      style: const TextStyle(fontSize: 14),
                    ),
                  );
                }
                return const SizedBox.shrink();
              })
              .toList(),
        ],
      );
    }

    // Default text rendering
    return Text(text, style: const TextStyle(fontSize: 14), softWrap: true);
  }

  Widget _botIcon() {
    return CircleAvatar(
      backgroundColor: Colors.white,
      radius: 20,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Image.asset(AppImages.ai, fit: BoxFit.contain),
      ),
    );
  }
}
