import 'package:chainly/core/helpers/exports.dart';

class StatusChip extends StatelessWidget {
  final String text;
  final bool selected;
  final Color color;
  final VoidCallback? onTap;

  const StatusChip({
    super.key,
    required this.text,
    required this.selected,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedTap(
      onTap: onTap,
      scaleDown: 0.95,
      child: AnimatedContainer(
        duration: AppAnimations.fast,
        curve: AppAnimations.defaultCurve,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? color.withValues(alpha: 0.2) : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? color.withValues(alpha: 0.5) : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: AnimatedDefaultTextStyle(
          duration: AppAnimations.fast,
          style: TextStyle(
            color: selected ? color : Colors.black87,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          ),
          child: Text(text),
        ),
      ),
    );
  }
}
