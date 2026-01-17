//Action card for manager screen
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';

Widget actionCard({required String image, required String text}) {
  return Container(
    // height: 110, // Removed fixed height to avoid overflow
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.teal.shade50,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Image.asset(image, width: 21, height: 21, fit: BoxFit.contain),
        ),
        verticalSpace(12),
        Text(
          text,
          style: AppTextStyles.body3Medium(
            color: AppColors.turquoise500,
            fontSize: 14,
          ),
        ),
      ],
    ),
  );
}
