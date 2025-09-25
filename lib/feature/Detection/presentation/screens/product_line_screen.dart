import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/utils/back_screen_header.dart';
import 'package:chainly/core/utils/custom_text_field.dart';
import 'package:chainly/feature/Auth/auth_imports.dart';
import 'package:chainly/feature/Detection/logic/cubit/product_line/product_line_cubit.dart';
import 'package:chainly/feature/Detection/data/models/product_lines/product_line_model.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

// Choose production line, then go to video analysis (upload only)
class ProductionLineScreen extends StatelessWidget {
  final bool isUploadMode;

  const ProductionLineScreen({super.key, this.isUploadMode = true});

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

    if (widget.isUploadMode) {
      // Go to video upload analysis screen
      Navigator.pushReplacementNamed(
        context,
        Routes.videoAnalysis,
        arguments: {'productionLineId': selectedProductLine!.id},
      );
    } else {
      Navigator.pushReplacementNamed(
        context,
        Routes.videoRecorder,
        arguments: {'productionLineId': selectedProductLine!.id},
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<ProductionLineCubit, ProductionLineState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                verticalSpace(40),

                BackScreenHeader(text: "Production Line"),
                verticalSpace(20),
                Text(
                  widget.isUploadMode
                      ? "Please select a production line before uploading"
                      : "Please select a production line before recording",
                  style: AppTextStyles.urbanist14Regular(
                    color: AppColors.black,
                  ),
                ),
                verticalSpace(20),
                _buildProductLineDropdown(state),
                verticalSpace(24),
                CustomButton(
                  text: widget.isUploadMode ? "Upload Video" : "Record Video",
                  onPressed: _goToVideoAnalysis,
                ),
                verticalSpace(16),
                buildCreateProductLineButton(context),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductLineDropdown(ProductionLineState state) {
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

      // Validate that selectedProductLine exists in the current list
      // If not, reset it to null to avoid dropdown assertion error
      if (selectedProductLine != null &&
          !productLines.any((p) => p.id == selectedProductLine!.id)) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          setState(() {
            selectedProductLine = null;
          });
        });
      }
      return DropdownButtonHideUnderline(
        child: DropdownButton2<ProductLine>(
          dropdownStyleData: DropdownStyleData(
<<<<<<< HEAD
            maxHeight: 250,
=======
            maxHeight: 200, // Set maximum height for scrollable dropdown
>>>>>>> 7a61906c93b8b9c409cef0742b4c413996580df3
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
            ),
            scrollbarTheme: ScrollbarThemeData(
              radius: const Radius.circular(40),
              thickness: WidgetStateProperty.all(6),
              thumbVisibility: WidgetStateProperty.all(true),
            ),
          ),
          isExpanded: true,
          hint: const Text('Select a production line'),
          value: selectedProductLine,
          items: productLines
              .map(
                (p) => DropdownMenuItem<ProductLine>(
                  value: p,
                  child: Text(
                    p.lineName,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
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
    child: const Center(
      child: CircularProgressIndicator(color: AppColors.primary),
    ),
  );

  Widget _errorDropdown(ProductionLineError state) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Failed to load production lines",
        style: TextStyle(color: Colors.red.shade600),
      ),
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
      children: [
        SizedBox(width: 4),
        Icon(Icons.info_outline, color: AppColors.primary),
        SizedBox(width: 8),
        Text("No production lines"),
      ],
    ),
  );

  Widget buildCreateProductLineButton(BuildContext context) {
    return BlocListener<ProductionLineCubit, ProductionLineState>(
      listener: (context, state) {
        if (state is ProductionLineCreated) {
          // Reset the selected production line to avoid dropdown assertion error
          setState(() {
            selectedProductLine = null;
          });
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (dialogContext) => AlertDialog(
              backgroundColor: Colors.white,
              icon: const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 30,
              ),
              title: Text(
                "Success",
                style: AppTextStyles.urbanist14Medium(color: Colors.green),
              ),
              content: const Text("Production line created successfully."),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop(); // Close the dialog
                    if (mounted) {
                      context
                          .read<ProductionLineCubit>()
                          .fetchProductionLines();
                    }
                  },
                  child: Text(
                    "OK",
                    style: AppTextStyles.urbanist14Medium(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          );
        }
      },
      child: Center(
        child: OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            side: const BorderSide(color: AppColors.primary),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          onPressed: () => showCreateProductLineDialog(context),
          icon: const Icon(Icons.add, color: AppColors.grey, size: 24),
          label: Text(
            "Create New Production Line",
            style: AppTextStyles.urbanist14Medium(
              color: AppColors.primary,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  void showCreateProductLineDialog(BuildContext context) {
    final lineNameController = TextEditingController();
    final descriptionController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.white,
        title: Text(
          "Create Production Line",
          style: AppTextStyles.urbanist14Medium(
            color: AppColors.primary,
            fontSize: 16,
          ),
        ),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextFormField(
                labelText: "Line Name",
                controller: lineNameController,
                validator: (value) =>
                    value == null || value.isEmpty ? "Required" : null,
              ),
              verticalSpace(16),

              CustomTextFormField(
                labelText: "Description",
                controller: descriptionController,
                validator: (value) =>
                    value == null || value.isEmpty ? "Required" : null,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              "Cancel",
              style: AppTextStyles.urbanist14Medium(color: AppColors.grey),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              elevation: 0,
            ),
            onPressed: () {
              if (formKey.currentState!.validate()) {
                // Use the original context that has access to ProductionLineCubit
                context.read<ProductionLineCubit>().createProductionLine(
                  lineName: lineNameController.text.trim(),
                  description: descriptionController.text.trim(),
                );
                Navigator.pop(
                  dialogContext,
                ); // Close dialog using dialog context
              }
            },
            child: Text(
              "Create",
              style: AppTextStyles.urbanist14Medium(color: AppColors.white),
            ),
          ),
        ],
      ),
    );
  }
}
