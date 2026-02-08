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
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 4, 8, 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                cursorColor: const Color(0xff2BB9A3),
                controller: controller,
                style: AppTextStyles.body3(color: AppColors.black800),

                decoration: InputDecoration(
                  hintText: _getHintText(),
                  hintStyle: AppTextStyles.body3(
                    color: const Color(0xffA0A0A0),
                  ),

                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {},
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xffDAF1EE),
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
                padding: const EdgeInsets.all(10),
                child: SvgPicture.asset(
                  AppImages.recordSVG,
                  width: 22,
                  height: 22,
                  colorFilter: const ColorFilter.mode(
                    Color(0xff2BB9A3),
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onSend,
              child: Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  color: Color(0xffDAF1EE),
                ),
                padding: const EdgeInsets.all(10),
                child: Image.asset(
                  AppImages.send,
                  width: 22,
                  height: 22,
                  color: const Color(0xff2BB9A3),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getHintText() {
    if (controller.text.isNotEmpty) return "";
    switch (currentContext) {
      case 'order':
        return "Enter order ID...";
      case 'defect_report':
        return "Enter production line ID...";
      default:
        return "Ask me anything...";
    }
  }
}
