import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/Home/data/models/prediction/prediction_model.dart';
import 'package:chainly/Feature/Manager/Home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/Feature/Manager/Home/logic/forecasting_cubit/forecasting_state.dart';
import 'package:flutter/cupertino.dart';

class DemandItem extends StatefulWidget {
  final String title;
  final String stock;
  final String productId;
  final VoidCallback? onTap;
  final int? index; // For stagger animation

  const DemandItem({
    super.key,
    required this.title,
    required this.stock,
    required this.productId,
    this.onTap,
    this.index,
  });

  @override
  State<DemandItem> createState() => _DemandItemState();
}

class _DemandItemState extends State<DemandItem> {
  bool showMessage = false;
  PredictionResponse? _currentPrediction;

  @override
  Widget build(BuildContext context) {
    final delay = widget.index != null
        ? AppAnimations.staggerDelay * widget.index!
        : Duration.zero;

    return AnimatedTap(
          onTap: () {
            setState(() => showMessage = !showMessage);
            if (widget.onTap != null) {
              widget.onTap!();
            }
          },
          scaleDown: 0.98,
          child: AnimatedContainer(
            duration: AppAnimations.normal,
            curve: AppAnimations.defaultCurve,
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: showMessage
                  ? AppColors.turquoise50.withValues(alpha: 0.3)
                  : AppColors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: showMessage
                    ? AppColors.primary.withValues(alpha: 0.3)
                    : AppColors.black50,
                width: showMessage ? 1.5 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title,
                            style: AppTextStyles.body3SemiBold(),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.stock,
                            style: AppTextStyles.fontTaglineMedium(
                              color: AppColors.black600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AnimatedRotation(
                      turns: showMessage ? 0.5 : 0,
                      duration: AppAnimations.fast,
                      curve: AppAnimations.defaultCurve,
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColors.black600,
                        size: 24,
                      ),
                    ),
                  ],
                ),
                AnimatedCrossFade(
                  firstChild: const SizedBox.shrink(),
                  secondChild: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: BlocConsumer<ForecastingCubit, ForecastingState>(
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
                              )
                              .animate(onPlay: (c) => c.repeat())
                              .fadeIn(duration: AppAnimations.fast)
                              .then()
                              .shimmer(duration: 1.seconds);
                        }

                        final cubit = context.read<ForecastingCubit>();
                        final prediction =
                            cubit.getPredictionForProduct(widget.productId) ??
                            _currentPrediction;

                        if (prediction != null) {
                          return _buildPredictionCard(prediction);
                        }

                        if (state is PredictionError &&
                            state.productId == widget.productId) {
                          return _buildErrorCard(state.message);
                        }

                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                  crossFadeState: showMessage
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: AppAnimations.normal,
                  sizeCurve: AppAnimations.defaultCurve,
                ),
              ],
            ),
          ),
        )
        .animate(delay: delay)
        .fadeIn(duration: AppAnimations.normal)
        .slideX(
          begin: -0.1,
          end: 0,
          duration: AppAnimations.normal,
          curve: AppAnimations.defaultCurve,
        );
  }

  Widget _buildPredictionCard(PredictionResponse prediction) {
    final isPositive = prediction.predicted_change_percentage > 0;
    final isNeutral = prediction.predicted_change_percentage == 0;

    return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isPositive ? AppColors.turquoise50 : Colors.red.shade50,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Icon(
                    isPositive
                        ? Icons.trending_up
                        : isNeutral
                        ? Icons.trending_flat
                        : Icons.trending_down,
                    color: isPositive
                        ? Colors.green
                        : isNeutral
                        ? Colors.grey
                        : Colors.red,
                  )
                  .animate()
                  .fadeIn(duration: AppAnimations.fast)
                  .scale(
                    begin: const Offset(0.5, 0.5),
                    end: const Offset(1, 1),
                    curve: AppAnimations.bounceCurve,
                  ),
              const SizedBox(width: 8),
              Expanded(
                    child: Text(
                      _formatPredictionMessage(prediction),
                      style: AppTextStyles.body3Medium(
                        color: AppColors.black600,
                      ),
                    ),
                  )
                  .animate()
                  .fadeIn(duration: AppAnimations.normal, delay: 50.ms)
                  .slideX(begin: 0.1, end: 0),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: AppAnimations.normal)
        .slideY(begin: -0.1, end: 0);
  }

  Widget _buildErrorCard(String message) {
    return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            "Failed to load prediction. Please try again.\n$message",
            style: const TextStyle(fontSize: 12, color: Colors.black87),
          ),
        )
        .animate()
        .fadeIn(duration: AppAnimations.fast)
        .shake(hz: 3, offset: const Offset(5, 0));
  }

  String _formatPredictionMessage(PredictionResponse prediction) {
    final percentage = prediction.predicted_change_percentage;

    return "The demand is expected to ${percentage > 0 ? "increase" : "decrease"} by ${percentage.abs().toStringAsFixed(1)}% this week.";
  }
}
