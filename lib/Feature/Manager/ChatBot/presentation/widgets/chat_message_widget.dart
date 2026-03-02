import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/ChatBot/presentation/widgets/bot_icon.dart';

class ChatMessageWidget extends StatelessWidget {
  final String text;
  final bool isUser;
  final int? index; // For stagger animation

  const ChatMessageWidget({
    super.key,
    required this.text,
    required this.isUser,
    this.index,
  });

  @override
  Widget build(BuildContext context) {
    final delay = index != null
        ? AppAnimations.staggerDelay * index!
        : Duration.zero;

    return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: isUser ? _buildUserMessage() : _buildBotMessage(),
        )
        .animate(delay: delay)
        .fadeIn(duration: AppAnimations.normal)
        .slideX(
          begin: isUser ? 0.2 : -0.2,
          end: 0,
          duration: AppAnimations.normal,
          curve: AppAnimations.defaultCurve,
        );
  }

  Widget _buildUserMessage() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xff2bb9a3),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Text(text, style: AppTextStyles.body3(color: Colors.white)),
        ),
        const SizedBox(width: 8),
        CircleAvatar(
          backgroundColor: const Color(0xff2bb9a3),
          radius: 18,
          child: Image.asset(AppImages.person, width: 22, height: 22),
        ),
      ],
    );
  }

  Widget _buildBotMessage() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        botIcon(),
        const SizedBox(width: 16),
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
            ),
            child: _buildFormattedText(),
          ),
        ),
      ],
    );
  }

  Widget _buildFormattedText() {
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
              .skip(2)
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
                      style: AppTextStyles.body3(color: Colors.black),
                    ),
                  );
                }
                return const SizedBox.shrink();
              })
              .toList(),
        ],
      );
    }
    return Text(
      text,
      style: AppTextStyles.body3(color: Colors.black),
      softWrap: true,
    );
  }
}
