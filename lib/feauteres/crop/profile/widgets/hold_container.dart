import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class HoldContainer extends StatelessWidget {
  const HoldContainer({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgBlack,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.all(12),
      child: child,
    );
  }
}
