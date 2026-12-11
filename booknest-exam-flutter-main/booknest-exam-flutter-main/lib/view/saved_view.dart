import 'package:booknest_exam/constant/app_colors.dart';
import 'package:flutter/material.dart';

class SavedView extends StatelessWidget {
  const SavedView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.bookmark_border, size: 48, color: AppColors.primary),
          SizedBox(height: 12),
          Text('Coming soon.'),
        ],
      ),
    );
  }
}
