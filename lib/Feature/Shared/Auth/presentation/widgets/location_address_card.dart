part of 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

class LocationAddressCard extends StatelessWidget {
  final String address;

  const LocationAddressCard({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 80,
      left: 15,
      right: 15,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on, color: Colors.green),
            const SizedBox(width: 8),
            Expanded(
              child: Text(address, style: const TextStyle(fontSize: 14)),
            ),
          ],
        ),
      ),
    );
  }
}
