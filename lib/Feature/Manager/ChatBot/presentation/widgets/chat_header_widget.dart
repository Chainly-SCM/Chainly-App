import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/ChatBot/presentation/screens/chat_history_screen.dart';

class ChatHeaderWidget extends StatelessWidget {
  const ChatHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildBackButton(context),
          const Text(
            "Chatbot",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 1.3,
              color: AppColors.primary,
            ),
          ),
          _buildHistoryButton(context),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return GestureDetector(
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
        child: const Icon(Icons.arrow_back, color: AppColors.primary, size: 22),
      ),
    );
  }

  Widget _buildHistoryButton(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        try {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ChatHistoryScreen()),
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
        child: const Icon(Icons.history, size: 22, color: AppColors.primary),
      ),
    );
  }
}
