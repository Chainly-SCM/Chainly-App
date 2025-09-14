import 'package:flutter/material.dart';

class DemandItem extends StatefulWidget {
  final String title;
  final String stock;
  final String message;

  const DemandItem({
    super.key,
    required this.title,
    required this.stock,
    required this.message,
  });

  @override
  State<DemandItem> createState() => _DemandItemState();
}

class _DemandItemState extends State<DemandItem> {
  bool showMessage = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          showMessage = !showMessage;
        });
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xffEAEAEA)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.title,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 4),
            Text(widget.stock,
                style: const TextStyle(color: Colors.black54, fontSize: 12)),

            if (showMessage) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.trending_up, color: Colors.teal, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(widget.message,
                          style: const TextStyle(fontSize: 12, color: Colors.black87)),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
