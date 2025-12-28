import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:flutter_svg/svg.dart';

class SimpleTrackingItem extends StatelessWidget {
  final String location;
  final String date;
  final String status;

  const SimpleTrackingItem({
    super.key,
    required this.location,
    required this.date,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset(
                      AppImages.locationSVG,
                      width: 20,
                      height: 20,
                    ),
                    horizontalSpace(8),
                    Expanded(
                      child: Text(
                        location,
                        style: AppTextStyles.body3(color: AppColors.black800),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.only(left: 28),
                  child: Text(
                    date,
                    style: AppTextStyles.body3(color: AppColors.black400),
                  ),
                ),
              ],
            ),
          ),
          horizontalSpace(12),
          buildStatusBadge(status),
        ],
      ),
    );
  }
}
