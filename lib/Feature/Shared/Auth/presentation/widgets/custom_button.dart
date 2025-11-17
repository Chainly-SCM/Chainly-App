part of 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

class CustomButton extends StatelessWidget {
  final String? imagePath;
  final String text;
  final VoidCallback onPressed;
  final bool isOutlined;
  final double? fontsize;

  const CustomButton({
    super.key,
    this.imagePath,
    required this.text,
    required this.onPressed,
    this.isOutlined = false,
    this.fontsize,
  });

  @override
  Widget build(BuildContext context) {
    final Widget label = Text(
      text,
      style: AppTextStyles.urbanist14Medium().copyWith(
        fontSize: fontsize ?? 19,
        color: AppColors.white,
      ),
    );

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: isOutlined
          ? (imagePath != null
                ? OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: onPressed,
                    icon: Image.asset(imagePath!, height: 20, width: 20),
                    label: label,
                  )
                : OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: onPressed,
                    child: label,
                  ))
          : (imagePath != null
                ? ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: onPressed,
                    icon: Image.asset(imagePath!, height: 20, width: 20),
                    label: label,
                  )
                : ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: onPressed,
                    child: label,
                  )),
    );
  }
}
