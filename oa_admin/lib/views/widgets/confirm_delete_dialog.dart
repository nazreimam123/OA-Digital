import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';

class ConfirmDeleteDialog extends StatelessWidget {
  final String itemName;
  final VoidCallback onDelete;

  const ConfirmDeleteDialog({
    super.key,
    required this.itemName,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Confirm Deletion', style: TextStyle(fontWeight: FontWeight.bold)),
      content: Text('Are you sure you want to permanently delete "$itemName"? This action cannot be undone.'),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.danger,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onPressed: () {
            onDelete();
            Get.back();
          },
          child: const Text('Delete'),
        ),
      ],
    );
  }
}
