import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:flutter_svg/svg.dart';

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
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 3,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 5),
            Expanded(
              child: TextField(
                cursorColor: AppColors.primary,
                controller: controller,
                decoration: InputDecoration(
                  hintText: _getHintText(),
                  hintStyle: AppTextStyles.body3(color: AppColors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(width: 5),
            GestureDetector(
              onTap: () {},
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xffDAF1EE),
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                padding: const EdgeInsets.all(16),
                child: SvgPicture.asset(
                  AppImages.recordSVG,
                  width: 20,
                  height: 20,
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onSend,
              child: Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  color: Color(0xffDAF1EE),
                ),
                padding: const EdgeInsets.all(16),
                child: Image.asset(AppImages.send, width: 20, height: 20),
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
