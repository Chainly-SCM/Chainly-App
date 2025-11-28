// lib/screens/results/results_screen.dart
import 'dart:io';

import 'package:chainly/Feature/Manager/Detection/Real_time/services/models_constant.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/services/database_service.dart';
import 'package:flutter/material.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  final DatabaseService _dbService = DatabaseService();
  List<Map<String, dynamic>> _products = [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final db = await _dbService.database;
    final products = await db.query(
      ModelConstants.productsTable,
      orderBy: 'timestamp DESC',
    );
    setState(() {
      _products = products;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Results Screen"),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _loadProducts),
        ],
      ),
      body: ListView.builder(
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          final isDefect = product['final_status'] == 'defect';

          return Card(
            margin: const EdgeInsets.all(8),
            color: isDefect ? Colors.red[50] : Colors.green[50],
            child: ListTile(
              leading: Icon(
                isDefect ? Icons.warning : Icons.check_circle,
                color: isDefect ? Colors.red : Colors.green,
                size: 40,
              ),
              title: Text(
                'Product: ${product['product_id']}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Status: ${product['final_status']}'),
                  Text('Max Defects: ${product['max_defects']}'),
                  Text('Frames Seen: ${product['frames_seen']}'),
                  Text('Timestamp: ${product['timestamp']}'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
