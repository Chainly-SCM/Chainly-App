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
        const SizedBox(width: 16),
        Flexible(
          child: Container(
            width: 270,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "How can I help you today?",
                  style: AppTextStyles.body3(color: AppColors.black800),
                ),
                const SizedBox(height: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: options.map((opt) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: GestureDetector(
                        onTap: () => _handleOptionTap(opt),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.black50,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            opt,
                            style: AppTextStyles.body3(
                              color: AppColors.black400,
                            ),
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
