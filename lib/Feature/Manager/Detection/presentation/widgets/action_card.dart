//Action card for manager screen
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';

Widget actionCard({
  required String image,
  required String text,
  int? index,
  VoidCallback? onTap,
}) {
  final delay = index != null
      ? AppAnimations.gridStaggerDelay * index!
      : Duration.zero;

  return AnimatedTap(
        onTap: onTap,
        scaleDown: 0.95,
        child: Container(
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
                    child: Image.asset(
                      image,
                      width: 21,
                      height: 21,
                      fit: BoxFit.contain,
                    ),
                  )
                  .animate(delay: delay)
                  .scale(
                    begin: const Offset(0.5, 0.5),
                    end: const Offset(1, 1),
                    duration: AppAnimations.normal,
                    curve: AppAnimations.snappyCurve,
                  ),
              verticalSpace(12),
              Text(
                    text,
                    style: AppTextStyles.body3Medium(
                      color: AppColors.turquoise500,
                      fontSize: 14,
                    ),
                  )
                  .animate(delay: delay + 50.ms)
                  .fadeIn(duration: AppAnimations.fast),
            ],
          ),
        ),
      )
      .animate(delay: delay)
      .fadeIn(duration: AppAnimations.normal)
      .scale(
        begin: const Offset(0.9, 0.9),
        end: const Offset(1, 1),
        curve: AppAnimations.defaultCurve,
      );
}
