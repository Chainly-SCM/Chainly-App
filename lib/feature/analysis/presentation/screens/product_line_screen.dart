import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/config/routes/app_router.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/feature/Auth/auth_imports.dart';
import 'package:chainly/feature/analysis/logic/cubit/product_line/product_line_cubit.dart';
import 'package:chainly/feature/analysis/data/models/product_lines/product_line_model.dart';
import 'package:chainly/core/di/dependency_injection.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Choose production line, then go to video analysis (upload only)
class ProductionLineScreen extends StatelessWidget {
  final bool isUploadMode;

  const ProductionLineScreen({
    super.key,
    this.isUploadMode = true, // 👈 اجعلها Upload فقط
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProductionLineCubit>()..fetchProductionLines(),
      child: _ProductionLineScreenContent(isUploadMode: isUploadMode),
    );
  }
}

class _ProductionLineScreenContent extends StatefulWidget {
  final bool isUploadMode;
  const _ProductionLineScreenContent({required this.isUploadMode});

  @override
  State<_ProductionLineScreenContent> createState() =>
      _ProductionLineScreenContentState();
}

class _ProductionLineScreenContentState
    extends State<_ProductionLineScreenContent> {
  ProductLine? selectedProductLine;
  bool isDropdownOpen = false;

 

  Future<void> _goToVideoAnalysis() async {
    if (selectedProductLine == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a production line first.")),
      );
      return;
    }
    Navigator.pushNamed(
      context,
      Routes.videoAnalysis,
      arguments: {'productionLineId': selectedProductLine!.id},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            decoration: const BoxDecoration(
              color: AppColors.lightGrey,
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(8),
            child: const Icon(Icons.arrow_back, color: Colors.black, size: 22),
          ),
        ),
        title: const Text(
          "Upload Video",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: BlocBuilder<ProductionLineCubit, ProductionLineState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Please select a production line before uploading",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 16),
                _buildProductLineDropdown(state),
                const SizedBox(height: 24),
                CustomButton(
                  text: "Upload Video",
                  onPressed: _goToVideoAnalysis,
                ),
                const SizedBox(height: 16),
                _buildCreateProductLineButton(context),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductLineDropdown(ProductionLineState state) {
    // … (الكود كما هو بدون تغيير)
    // فقط نفس دالة الـ dropdown
    // ---------------------------
    if (state is ProductionLineLoading) {
      return _loadingDropdown();
    }
    if (state is ProductionLineError) {
      return _errorDropdown(state);
    }
    if (state is ProductionLineLoaded) {
      final productLines = state.response.items;
      if (productLines.isEmpty) {
        return _emptyDropdown();
      }
      return DropdownButtonHideUnderline(
        child: DropdownButton2<ProductLine>(
          isExpanded: true,
          hint: const Text('Select a production line'),
          value: selectedProductLine,
          items: productLines
              .map(
                (p) => DropdownMenuItem<ProductLine>(
                  value: p,
                  child: Text(p.lineName,
                      style: const TextStyle(fontWeight: FontWeight.w500)),
                ),
              )
              .toList(),
          onChanged: (value) {
            setState(() {
              selectedProductLine = value;
              isDropdownOpen = false;
            });
          },
          onMenuStateChange: (isOpen) =>
              setState(() => isDropdownOpen = isOpen),
        ),
      );
    }
    return _emptyDropdown();
  }

  Widget _loadingDropdown() => Container(
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade400),
          color: Colors.white,
        ),
        child: const Center(child: CircularProgressIndicator()),
      );

  Widget _errorDropdown(ProductionLineError state) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Failed to load production lines",
              style: TextStyle(color: Colors.red.shade600)),
          TextButton(
            onPressed: () =>
                context.read<ProductionLineCubit>().fetchProductionLines(),
            child: const Text("Retry"),
          ),
        ],
      );

  Widget _emptyDropdown() => Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade400),
          color: Colors.grey.shade50,
        ),
        child: const Row(
          children: [Icon(Icons.info_outline), SizedBox(width: 8), Text("No production lines")],
        ),
      );

  Widget _buildCreateProductLineButton(BuildContext context) {
    // نفس الكود القديم لإنشاء Production Line
    return BlocListener<ProductionLineCubit, ProductionLineState>(
      listener: (context, state) {
        if (state is ProductionLineCreated) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  'Production line "${state.productLine.lineName}" created successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      },
      child: OutlinedButton.icon(
        onPressed: () => _showCreateProductLineDialog(context),
        icon: const Icon(Icons.add),
        label: const Text("Create New Production Line"),
      ),
    );
  }

  void _showCreateProductLineDialog(BuildContext context) {
    // … كما هو
  }
}
