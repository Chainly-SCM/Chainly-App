import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/home/data/models/prediction/prediction_model.dart';
import 'package:chainly/feature/home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/feature/home/logic/forecasting_cubit/forecasting_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DemandItem extends StatefulWidget {
  final String title;
  final String stock;
  final String productId;
  final VoidCallback? onTap;

  const DemandItem({
    super.key,
    required this.title,
    required this.stock,
    required this.productId,
    this.onTap,
  });

  @override
  State<DemandItem> createState() => _DemandItemState();
}

class _DemandItemState extends State<DemandItem> {
  bool showMessage = false;
  PredictionResponse? _currentPrediction;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() => showMessage = !showMessage);
        if (widget.onTap != null) {
          widget.onTap!();
        }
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
            Text(
              widget.title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              widget.stock,
              style: const TextStyle(color: Colors.black54, fontSize: 12),
            ),
            if (showMessage) ...[
              const SizedBox(height: 8),
              BlocConsumer<ForecastingCubit, ForecastingState>(
                listener: (context, state) {
                  // عند استقبال حالة تنبؤ جديدة، التحقق إذا كانت لهذا المنتج المحدد
                  if (state is PredictionLoaded &&
                      state.productId == widget.productId) {
                    setState(() {
                      _currentPrediction = state.prediction;
                    });
                  } else if (state is PredictionError &&
                      state.productId == widget.productId) {
                    setState(() {
                      _currentPrediction = null;
                    });
                  }
                },
                builder: (context, state) {
                  // التحقق إذا كانت حالة التحميل خاصة بهذا المنتج
                  final bool isLoadingForThisProduct =
                      state is LoadingPrediction &&
                      state.productId == widget.productId;

                  // إذا كان التحميل جارٍ لهذا المنتج، عرض مؤشر التحميل
                  if (isLoadingForThisProduct) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primary,
                        ),
                      ),
                    );
                  }

                  // الحصول على التنبؤ من الـ Cubit لهذا المنتج المحدد
                  final cubit = context.read<ForecastingCubit>();
                  final prediction =
                      cubit.getPredictionForProduct(widget.productId) ??
                      _currentPrediction;

                  if (prediction != null) {
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.teal.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            prediction.predicted_change_percentage > 0
                                ? Icons.trending_up
                                : prediction.predicted_change_percentage < 0
                                ? Icons.trending_down
                                : Icons.trending_flat,
                            color:
                                prediction.predicted_change_percentage.abs() >
                                    15
                                ? Colors.red.shade400
                                : prediction.predicted_change_percentage.abs() >
                                      10
                                ? Colors.orange.shade400
                                : Colors.teal.shade300,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _formatPredictionMessage(prediction),
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is PredictionError &&
                      state.productId == widget.productId) {
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        "Failed to load prediction. Please try again.\n${state.message}",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black87,
                        ),
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatPredictionMessage(PredictionResponse prediction) {
    final percentage = prediction.predicted_change_percentage;

    return "The demand is expected to ${percentage > 0 ? "increase" : "decrease"} by ${percentage.abs().toStringAsFixed(1)}% tomorrow";
  }
}
