import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class DashboardCard extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? action;

  const DashboardCard({
    super.key,
    required this.title,
    required this.child,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textPrimary),
                ),
                if (action != null) action!,
              ],
            ),
            const Divider(height: 24, color: AppColors.border),
            child,
          ],
        ),
      ),
    );
  }
}
