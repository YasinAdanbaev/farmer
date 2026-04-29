import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.title,
    this.color = AppColors.mainGreen,
    this.textColor = Colors.white,
    required this.onPressed,
    this.isLoading = false,
    this.fontSize,
    this.verticalPadding,
    this.loadingColor,
    super.key,
  }) : icon = null;

  const CustomButton.icon({
    required this.title,
    this.color = AppColors.mainGreen,
    this.textColor = Colors.white,
    required this.onPressed,
    this.isLoading = false,
    required this.icon,
    this.fontSize,
    this.verticalPadding,
    this.loadingColor,
    super.key,
  });

  final VoidCallback onPressed;
  final String title;
  final double? fontSize;
  final double? verticalPadding;
  final Color color;
  final Color textColor;
  final bool isLoading;
  final Widget? icon;
  final Color? loadingColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      child: GestureDetector(
        onTap: isLoading ? null : onPressed,
        child: Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(
            horizontal: 8.w,
            vertical: verticalPadding ?? 14.h,
          ),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: isLoading
              ? Center(
                  child: CupertinoActivityIndicator(
                    color: loadingColor ?? context.th.primaryColorDark,
                  ),
                )
              : _buildContent(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    final text = Text(
      title,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: textColor,
        fontSize: fontSize ?? 16.sp,
        fontWeight: FontWeight.w700,
      ),
    );

    if (icon == null) return text;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [icon!, 4.horizontalSpace, Flexible(child: text)],
    );
  }
}
