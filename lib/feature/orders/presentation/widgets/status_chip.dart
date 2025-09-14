import 'package:chainly/core/helpers/exports.dart';

class StatusChip extends StatelessWidget {
  final String text;
  final bool selected;
  final Color color;

  const StatusChip({
    super.key,
    required this.text,
    required this.selected,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? color.withOpacity(0.2) : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? color : Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
