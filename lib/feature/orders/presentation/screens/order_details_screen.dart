import 'package:chainly/feature/orders/presentation/widgets/editable_location_widget.dart';
import 'package:chainly/feature/orders/presentation/widgets/order_info_section.dart';
import 'package:flutter/material.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/app_header.dart';
import '../../data/models/order_reponse_model.dart';

class OrderDetailsScreen extends StatefulWidget {
  final OrderItem order;
  const OrderDetailsScreen({super.key, required this.order});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  bool isEditMode = false;
  String? editingSection;
  final idController = TextEditingController();
  final publicCodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Use real order data passed from the list
    idController.text = widget.order.orderId.toString();
    publicCodeController.text = widget.order.code.isNotEmpty
        ? '${widget.order.code}'
        : '';
  }

  void toggleEditMode() {
    setState(() {
      isEditMode = !isEditMode;
      if (!isEditMode) editingSection = null;
    });
  }

  void toggleSection(String key) {
    setState(() {
      editingSection = editingSection == key ? null : key;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const SizedBox(height: 20),
            AppHeader(
              title: "Order Details",
              trailingIcon: isEditMode ? Icons.close : Icons.edit,
              onTrailingTap: toggleEditMode,
            ),
            const SizedBox(height: 24),

            const SizedBox(height: 16),

            OrderInfoSection(
              isEditMode: isEditMode,
              isEditing: editingSection == 'orderInfo',
              idController: idController,
              publicCodeController: publicCodeController,
              orderId: widget.order.orderId.toString(),
              toggleSection: () => toggleSection('orderInfo'),
            ),

            const SizedBox(height: 24),
            const Text(
              'Tracking',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),

            // First tracking step reflects the current/last status from the order
            EditableLocationWidget(
              title: "Current Status",
              status: widget.order.lastStatus,
              isEditMode: isEditMode,
              isEditing: editingSection == "Current Status",
              toggleSection: () => toggleSection("Current Status"),
            ),

            // Other steps remain as examples (replace when API provides full tracking details)
            EditableLocationWidget(
              title: "Company's Location 2",
              status: "InTransit",
              isEditMode: isEditMode,
              isEditing: editingSection == "Company's Location 2",
              toggleSection: () => toggleSection("Company's Location 2"),
            ),
            EditableLocationWidget(
              title: "El-Qamar Shores, Red Sea",
              status: "InTransit",
              isEditMode: isEditMode,
              isEditing: editingSection == "El-Qamar Shores, Red Sea",
              toggleSection: () => toggleSection("El-Qamar Shores, Red Sea"),
            ),
            EditableLocationWidget(
              title: "User's Location",
              status: "Delivered",
              isEditMode: isEditMode,
              isEditing: editingSection == "User's Location",
              toggleSection: () => toggleSection("User's Location"),
            ),
          ],
        ),
      ),
    );
  }
}
