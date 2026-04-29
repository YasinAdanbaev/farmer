import 'package:farmer/core/app_assets/app_icons.dart';
import 'package:farmer/core/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:farmer/core/theme/app_colors.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    this.hint,
    this.maxLength,
    this.contentPadding,
    this.textCapitalization = TextCapitalization.none,
    this.onChanged,
    this.controller,
    this.textStyle,
    this.hintStyle,
    this.keyBoardType = TextInputType.text,
    this.textInputAction = TextInputAction.done,
    this.inputFormatters,
    this.onFieldSubmitted,
    this.onEditingComplete,
    this.validator,
    this.minLines = 1,
    this.maxLines = 4,
    this.readOnly = false,
    this.enabled = true,
    this.suffixIcon,
    this.errorMaxLines = 3,
    this.focusNode,
    this.prefixIcon,
    this.border,
    this.canObscure = false,
    this.onTap,
    this.isLogin = false,
  });

  final String? hint;
  final Function(String)? onChanged;
  final TextEditingController? controller;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextInputType keyBoardType;
  final TextInputAction textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final Function(String)? onFieldSubmitted;
  final VoidCallback? onEditingComplete;
  final int minLines;
  final int maxLines;
  final bool readOnly;
  final bool enabled;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final int? errorMaxLines;
  final FocusNode? focusNode;
  final InputBorder? border;
  final bool canObscure;
  final EdgeInsetsGeometry? contentPadding;
  final TextCapitalization textCapitalization;
  final int? maxLength;
  final VoidCallback? onTap;
  final bool isLogin;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  final _controller = TextEditingController();
  late bool _obscureText = widget.canObscure;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static final _border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16.r),
    borderSide: const BorderSide(
      color: Color(0xFFD9D9D9),
      width: 1,
    ),
  );

  TextEditingController get controller {
    return widget.controller ?? _controller;
  }

  Widget? get _suffixIcon {
    if (widget.canObscure) {
      return GestureDetector(
        child: Padding(
          padding: EdgeInsets.only(right: 8.w),
          child: Image.asset(
            _obscureText ? AppIcons.visible : AppIcons.invisible,
            width: 20.w,
            height: 20.w,
          ),
        ),
        onTap: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
      );
    }

    return widget.suffixIcon ??
        (controller.text.isEmpty || widget.readOnly
            ? null
            : GestureDetector(
                child: Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: SvgPicture.asset(AppIcons.cancel),
                ),
                onTap: () {
                  setState(() {
                    controller.clear();
                  });
                  if (widget.onChanged != null) widget.onChanged!('');
                },
              ));
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return TextFormField(
          textCapitalization: widget.textCapitalization,
          obscureText: _obscureText,
          maxLength: widget.maxLength,
          minLines: widget.minLines,
          onTap: widget.onTap,
          maxLines: widget.canObscure ? 1 : widget.maxLines,
          keyboardType: widget.keyBoardType,
          readOnly: widget.readOnly,
          focusNode: widget.focusNode,
          style: widget.textStyle ??
              context.textTh.bodyLarge!.copyWith(
                color: context.th.primaryColorDark,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
          controller: widget.controller ?? _controller,
          inputFormatters: widget.inputFormatters,
          textInputAction: widget.textInputAction,
          onFieldSubmitted: widget.onFieldSubmitted,
          onEditingComplete: widget.onEditingComplete,
          enabled: widget.enabled,
          decoration: InputDecoration(
            counterText: '',
            errorMaxLines: widget.errorMaxLines,
            hintText: widget.hint,
            hintStyle: widget.hintStyle,
            contentPadding: widget.contentPadding,
            border: widget.isLogin ? _border : widget.border,
            enabledBorder: widget.isLogin ? _border : widget.border,
            focusedBorder: widget.isLogin ? _border : widget.border,
            disabledBorder: widget.isLogin ? _border : widget.border,
            errorBorder: widget.isLogin
                ? _border.copyWith(
                    borderSide: BorderSide(color: AppColors.inputError),
                  )
                : widget.border?.copyWith(
                    borderSide: BorderSide(color: AppColors.inputError),
                  ),
            focusedErrorBorder: widget.isLogin
                ? _border.copyWith(
                    borderSide: BorderSide(color: AppColors.inputError),
                  )
                : widget.border?.copyWith(
                    borderSide: BorderSide(color: AppColors.inputError),
                  ),
            filled: true,
            fillColor: widget.isLogin ? Colors.white : Color(0xFFF0F0F3),
            suffixIconConstraints: const BoxConstraints(
              minHeight: 0,
              minWidth: 40,
            ),
            prefixIcon: widget.prefixIcon,
            suffixIcon: widget.suffixIcon ?? _suffixIcon,
          ),
          onChanged: (val) {
            if (val.isEmpty || val.length == 1) setState(() {});
            if (widget.onChanged != null) widget.onChanged!(val);
          },
          validator: widget.validator ??
              (value) {
                if (controller.text.trim().isEmpty) {
                  return context.tr('enter-text');
                }
                return null;
              },
        );
      },
    );
  }
}
