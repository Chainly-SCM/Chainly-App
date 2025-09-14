import 'package:flutter/material.dart';
import '../screens/filter_screen.dart';

class SearchFilterRow extends StatelessWidget {
  const SearchFilterRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: const [
                SizedBox(width: 8),
                Icon(Icons.search, color: Colors.grey),
                SizedBox(width: 8),
                Text("Search...", style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        buildIconButton(
          onTap:
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FilterScreen()),
              ),
          icon: Icons.filter_list,
        ),
      ],
    );
  }

  Widget buildIconButton({VoidCallback? onTap, required IconData icon}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.black),
      ),
    );
  }
}
