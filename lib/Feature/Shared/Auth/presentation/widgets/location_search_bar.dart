part of 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

class LocationSearchBar extends StatelessWidget {
  final TextEditingController controller;

  const LocationSearchBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 20,
      left: 15,
      right: 15,
      child: TextField(
        controller: controller,
        readOnly: true,
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.white,
          hintText: "Search",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
