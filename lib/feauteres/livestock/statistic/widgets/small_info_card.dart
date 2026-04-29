import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────
// Small info card for the grid
// ─────────────────────────────────────────────────────
class SmallInfoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String footerLabel;
  final String footerAmount;

  const SmallInfoCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.footerLabel,
    required this.footerAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 16,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              if (subtitle.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textWrite,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            footerLabel,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            footerAmount,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.mainGreen,
            ),
          ),
        ],
      ),
    );
  }
}
