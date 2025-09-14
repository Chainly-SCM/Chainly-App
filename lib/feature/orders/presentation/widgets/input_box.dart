import 'package:chainly/core/helpers/exports.dart';

class InputBox extends StatelessWidget {
  final String label;
  const InputBox({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 15, color: Colors.black54),
      ),
    );
  }
}
