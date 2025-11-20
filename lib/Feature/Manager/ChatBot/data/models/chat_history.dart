class ChatStorage {
  static final List<ChatSession> sessions = [];

  static void saveSession(List<Map<String, String>> messages) {
    sessions.add(
      ChatSession(
        date: DateTime.now().toString().substring(0, 16),
        messages: List<Map<String, String>>.from(messages),
      ),
    );
  }
}

class ChatSession {
  final String date;
  final List<Map<String, String>> messages;
  ChatSession({required this.date, required this.messages});
}
