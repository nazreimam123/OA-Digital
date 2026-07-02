import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;

    switch (status) {
      case 'Active':
      case 'Paid':
      case 'Delivered':
        bg = AppColors.success.withOpacity(0.12);
        fg = AppColors.success;
        break;
      case 'Pending':
      case 'Processing':
        bg = AppColors.warning.withOpacity(0.12);
        fg = AppColors.warning;
        break;
      case 'Out for Delivery':
        bg = AppColors.info.withOpacity(0.12);
        fg = AppColors.info;
        break;
      case 'Draft':
      case 'Failed':
      case 'Cancelled':
      case 'Blocked':
        bg = AppColors.danger.withOpacity(0.12);
        fg = AppColors.danger;
        break;
      default:
        bg = AppColors.textLight.withOpacity(0.12);
        fg = AppColors.textSecondary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(color: fg, fontWeight: FontWeight.bold, fontSize: 11),
      ),
    );
  }
}
