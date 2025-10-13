import 'package:chainly/core/helpers/exports.dart';

class ChatInputWidget extends StatelessWidget {
  final TextEditingController controller;
  final String? currentContext;
  final VoidCallback onSend;

  const ChatInputWidget({
    super.key,
    required this.controller,
    required this.currentContext,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: _getHintText(),
                  border: InputBorder.none,
                ),
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.mic_none_outlined, color: Colors.grey),
            ),
            GestureDetector(
              onTap: onSend,
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xffDAF1EE),
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(8),
                child: Image.asset(AppImages.send, width: 25, height: 25),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getHintText() {
    switch (currentContext) {
      case 'order':
        return "Enter order ID...";
      case 'defect_report':
        return "Enter production line ID...";
      default:
        return "Type a message...";
    }
  }
}
