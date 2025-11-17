import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/Home/data/models/prediction/prediction_model.dart';
import 'package:chainly/Feature/Manager/Home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/Feature/Manager/Home/logic/forecasting_cubit/forecasting_state.dart';
import 'package:flutter/cupertino.dart';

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
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xffEAEAEA)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: AppTextStyles.urbanist16Bold(fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              widget.stock,
              style: AppTextStyles.urbanist12Regular(color: Colors.black54),
            ),
            if (showMessage) ...[
              const SizedBox(height: 8),
              BlocConsumer<ForecastingCubit, ForecastingState>(
                listener: (context, state) {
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
                  final bool isLoadingForThisProduct =
                      state is LoadingPrediction &&
                      state.productId == widget.productId;

                  if (isLoadingForThisProduct) {
                    return Center(
                      child: CupertinoActivityIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }

                  final cubit = context.read<ForecastingCubit>();
                  final prediction =
                      cubit.getPredictionForProduct(widget.productId) ??
                      _currentPrediction;

                  if (prediction != null) {
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.teal.shade50,
                        borderRadius: BorderRadius.circular(16),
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
                              style: AppTextStyles.urbanist14Regular(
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
