import 'dart:math';
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:flutter/material.dart';

class InsightsSummaryCard extends StatelessWidget {
  final int defectedCount;
  final int flawlessCount;
  final double defectPercent; // 0.0 to 1.0

  const InsightsSummaryCard({
    super.key,
    required this.defectedCount,
    required this.flawlessCount,
    required this.defectPercent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.black100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ──────────────────────────────────────────
          Row(
            children: [
              Image.asset(
                AppImages.summary,
                width: 20,
                height: 20,
                fit: BoxFit.contain,
              ),
              horizontalSpace(8),
              Text(
                'Summary',
                style: AppTextStyles.fontTaglineMedium(
                  color: AppColors.black600,
                ),
              ),
            ],
          ),
          verticalSpace(10),
          // ── Badges + Gauge ──────────────────────────────────
          Row(
            children: [
              // Left: count badges (natural width, no Expanded)
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _CountBadge(
                    icon: AppImages.defected,
                    label: '$defectedCount Defected',
                    background: AppColors.redBackground,
                    textColor: AppColors.insightRed,
                    iconColor: AppColors.insightRed,
                  ),
                  verticalSpace(15),
                  _CountBadge(
                    icon: AppImages.flawless,
                    label: '$flawlessCount Flawless',
                    background: AppColors.turquoise100,
                    textColor: AppColors.turquoise500,
                    iconColor: AppColors.turquoise500,
                  ),
                ],
              ),
              horizontalSpace(15),
              // Right: semicircle defect gauge
              Expanded(child: _DefectGauge(percent: defectPercent)),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Count Badge ─────────────────────────────────────────────────────────────

class _CountBadge extends StatelessWidget {
  final String icon;
  final String label;
  final Color background;
  final Color textColor;
  final Color iconColor;

  const _CountBadge({
    required this.icon,
    required this.label,
    required this.background,
    required this.textColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            icon,
            width: 20,
            height: 20,
            color: iconColor,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 8),
          Text(label, style: AppTextStyles.body3Medium(color: textColor)),
        ],
      ),
    );
  }
}

// ─── Defect Gauge (true semicircle) ──────────────────────────────────────────

class _DefectGauge extends StatelessWidget {
  final double percent; // 0.0 – 1.0

  const _DefectGauge({required this.percent});

  @override
  Widget build(BuildContext context) {
    final displayPercent = (percent * 100).round().clamp(0, 100);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFE1E1), Color(0xFFFFFFFF)],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Label ────────────────────────────────────────────
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Defect Percentage',
                style: AppTextStyles.fontTaglineMedium(
                  color: AppColors.insightRed,
                ),
              ),
              const SizedBox(width: 6),
              Image.asset(
                AppImages.defected,
                width: 14,
                height: 14,
                color: AppColors.insightRed,
              ),
            ],
          ),
          verticalSpace(5),

          // ── Semicircle gauge ─────────────────────────────────
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SizedBox(
              width: 110,
              height: 65,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  CustomPaint(
                    size: const Size(110, 65),
                    painter: _SemiCircleGaugePainter(
                      percent: percent.clamp(0.0, 1.0),
                      trackColor: const Color(0xFFF8D7CC),
                      progressColor: AppColors.insightRed,
                      strokeWidth: 8,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Text(
                      '$displayPercent%',
                      style: AppTextStyles.body1Medium(
                        color: const Color(0xFFF29090),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Painter ─────────────────────────────────────────────────────────────────

class _SemiCircleGaugePainter extends CustomPainter {
  final double percent;
  final Color trackColor;
  final Color progressColor;
  final double strokeWidth;

  const _SemiCircleGaugePainter({
    required this.percent,
    required this.trackColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2 - strokeWidth / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // ── Track (full 180° from left → top → right) ───────────
    canvas.drawArc(
      rect,
      pi, // start at 9 o'clock (left)
      pi, // sweep 180° clockwise to 3 o'clock (right)
      false,
      Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );

    // ── Progress ─────────────────────────────────────────────
    if (percent > 0) {
      canvas.drawArc(
        rect,
        pi,
        pi * percent,
        false,
        Paint()
          ..color = progressColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_SemiCircleGaugePainter old) => old.percent != percent;
}
