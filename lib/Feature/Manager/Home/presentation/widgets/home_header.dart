import 'package:chainly/core/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  Widget _buildCircleIcon(
    String imagePath, {
    VoidCallback? onTap,
    int index = 0,
  }) {
    return AnimatedTap(
          onTap: onTap,
          scaleDown: 0.9,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xffF0F0F0),
              borderRadius: BorderRadius.circular(15),
            ),
            padding: const EdgeInsets.all(8),
            child: Image.asset(
              imagePath,
              width: 20,
              height: 20,
              fit: BoxFit.contain,
            ),
          ),
        )
        .animate(delay: Duration(milliseconds: 100 * index))
        .fadeIn(duration: AppAnimations.normal)
        .scale(
          begin: const Offset(0.8, 0.8),
          end: const Offset(1, 1),
          curve: AppAnimations.snappyCurve,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (ctx) => Row(
        children: [
          _buildCircleIcon(
            AppImages.name,
            onTap: () {
              Navigator.pushNamed(context, Routes.profileScreen);
            },
            index: 0,
          ),
          const Spacer(),
          //_buildCircleIcon(AppImages.notification, index: 1),
          const SizedBox(width: 8),
          _buildCircleIcon(
            AppImages.drawer,
            onTap: () {
              Scaffold.of(ctx).openEndDrawer();
            },
            index: 2,
          ),
        ],
      ),
    );
  }
}
