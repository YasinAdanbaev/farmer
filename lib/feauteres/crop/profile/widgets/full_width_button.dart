import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────
// Full–width action button with “+”
// ─────────────────────────────────────────────────────
class FullWidthButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const FullWidthButton({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.bgBlack,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const Icon(
              Icons.add_circle_outlined,
              size: 24,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
