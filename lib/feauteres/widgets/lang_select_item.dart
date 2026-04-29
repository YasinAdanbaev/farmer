import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/core/theme/theme_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class LangSelectItem<T> extends StatelessWidget {
  const LangSelectItem({
    super.key,
    required this.value,
    required this.groupValue,
    this.imagePath,
    required this.title,
    required this.onChanged,
  });

  final T value;
  final T groupValue;
  final String? imagePath;
  final String title;
  final Function(T) onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashFactory: NoSplash.splashFactory,
      onTap: () {
        if (groupValue != value) {
          onChanged(value);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: isDark(context) ? AppColors.containerDark : Colors.white,
        ),
        padding: EdgeInsets.all(15.w),
        child: Row(
          children: [
            imagePath == null
                ? ClipRRect(
                  borderRadius: BorderRadius.circular(120),
                  child: SizedBox(
                    height: 24.w,
                    width: 24.w,
                    child: const FlutterLogo(),
                  ),
                )
                : Stack(
                  children: [
                    Container(
                      width: 24.h,
                      height: 24.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(120),
                        color: Colors.white,
                      ),
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(120),
                      child: Image.asset(
                        imagePath!,
                        width: 24.h,
                        height: 24.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
            SizedBox(width: 10.w),
            Text(
              title,
              style: TextStyle(
                color: context.th.primaryColorDark,
                fontSize: 16.sp,
              ),
            ),
            const Spacer(),
            SizedBox(
              width: 22.w,
              height: 22.w,
              child:
                  groupValue == value
                      ? isDark(context)
                          ? SvgPicture.asset('assets/icons/lang_dark.svg')
                          : SvgPicture.asset('assets/icons/lang_light.svg')
                      : Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(120),
                          border: Border.all(
                            color: AppColors.light.systemGrey,
                            width: 1.5,
                          ),
                        ),
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
