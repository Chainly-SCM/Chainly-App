import 'package:chainly/Core/helpers/exports.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isOutlined;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutlined ? Colors.white : AppColors.primary,
          foregroundColor: isOutlined ? AppColors.borderGrey : Colors.white,
          minimumSize: const Size.fromHeight(56), // 👈 ارتفاع الزرار ثابت
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side:
                isOutlined
                    ? const BorderSide(color: AppColors.borderGrey, width: 1.2)
                    : BorderSide.none,
          ),
          elevation: isOutlined ? 0 : 2,
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
            fontWeight: isOutlined ? FontWeight.w500 : FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
