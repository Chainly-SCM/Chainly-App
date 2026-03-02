import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/screens/SupplierInfo.dart';

class SupplierItem extends StatelessWidget {
  final int id;
  final String name;
  final String distance;
  final int? index; // For stagger animation

  const SupplierItem({
    super.key,
    required this.id,
    required this.name,
    required this.distance,
    this.index,
  });

  @override
  Widget build(BuildContext context) {
    final delay = index != null
        ? AppAnimations.staggerDelay * index!
        : Duration.zero;

    return AnimatedTap(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SupplierInfoScreen(supplierId: id),
              ),
            );
          },
          scaleDown: 0.98,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    name.length > 20 ? '${name.substring(0, 20)}...' : name,
                    style: AppTextStyles.urbanist14Regular(),
                  ),
                ),
                Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.teal.shade50,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            AppImages.location,
                            width: 16,
                            height: 16,
                            color: Colors.teal,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            distance,
                            style: AppTextStyles.urbanist14Regular(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    )
                    .animate(delay: delay + 100.ms)
                    .fadeIn(duration: AppAnimations.fast)
                    .slideX(begin: 0.2, end: 0),
              ],
            ),
          ),
        )
        .animate(delay: delay)
        .fadeIn(duration: AppAnimations.normal)
        .slideX(
          begin: -0.1,
          end: 0,
          duration: AppAnimations.normal,
          curve: AppAnimations.defaultCurve,
        );
  }
}
