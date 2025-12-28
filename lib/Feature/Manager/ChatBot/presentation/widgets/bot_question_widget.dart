import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/ChatBot/logic/chat_message_handler.dart';
import 'package:chainly/Feature/Manager/ChatBot/utils/chat_message_formatter.dart';
import 'package:chainly/Feature/Manager/ChatBot/presentation/widgets/bot_icon.dart';

class BotQuestionWidget extends StatelessWidget {
  final Function(String, String) onOptionSelected;

  const BotQuestionWidget({super.key, required this.onOptionSelected});

  @override
  Widget build(BuildContext context) {
    final options = ChatMessageHandler.getChatOptions();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        botIcon(),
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
                Text("How can I help you today?", style: AppTextStyles.body3()),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: options.map((opt) {
                    return GestureDetector(
                      onTap: () => _handleOptionTap(opt),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.black50,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          opt,
                          style: AppTextStyles.body3(
                            color: AppColors.black400,
                            fontSize: 13,
                          ),
                        ),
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

  void _handleOptionTap(String option) {
    final response = ChatMessageFormatter.formatOptionResponse(option);
    onOptionSelected(option, response);
  }
}
