import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/ChatBot/data/models/chat_history.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/widgets/app_header.dart';

class ChatDetailScreen extends StatelessWidget {
  final ChatSession session;
  const ChatDetailScreen({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffDAF1EE),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(12),
            child: AppHeader(title: "Chat on ${session.date}"),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: session.messages.length,
              itemBuilder: (context, index) {
                final msg = session.messages[index];
                final isUser = msg["role"] == "user";

                return Row(
                  mainAxisAlignment: isUser
                      ? MainAxisAlignment.end
                      : MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!isUser)
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Image.asset(AppImages.ai, fit: BoxFit.contain),
                        ),
                      ),

                    if (!isUser) const SizedBox(width: 8),

                    Flexible(
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isUser
                              ? const Color(0xff2bb9a3)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          msg["text"] ?? "",
                          style: TextStyle(
                            color: isUser ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),

                    if (isUser) const SizedBox(width: 8),

                    if (isUser)
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: const Color(0xff2bb9a3),
                        child: Image.asset(
                          AppImages.person,
                          width: 20,
                          height: 20,
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
