import 'package:farmer/core/app_user.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/helpers/app_limits.dart';
import 'package:farmer/core/localization/app_localizations.dart';
import 'package:farmer/core/theme/theme_util.dart';
import 'package:farmer/feauteres/widgets/custom_textfield.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomPhoneChoose extends StatefulWidget {
  const CustomPhoneChoose({
    super.key,
    required this.controller,
    required this.countryController,
    this.formKey,
    this.padding,
    this.focusNode,
    this.validator,
    this.errorMaxLines,
  });

  final TextEditingController controller;
  final TextEditingController countryController;
  final GlobalKey<FormState>? formKey;
  final EdgeInsetsGeometry? padding;
  final FocusNode? focusNode;
  final String? Function(String?)? validator;
  final int? errorMaxLines;

  @override
  State<CustomPhoneChoose> createState() => _CustomPhoneChooseState();
}

class _CustomPhoneChooseState extends State<CustomPhoneChoose> {
  late final FlCountryCodePicker _countryPicker;
  late CountryCode _countryCode;

  OutlineInputBorder _getBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: Theme.of(context).hintColor),
    );
  }

  @override
  void initState() {
    _countryCode =
        (AppUser.fromNL
            ? CountryCode.fromDialCode("+31")
            : CountryCode.fromDialCode("+49"))!;

    super.initState();
    widget.countryController.text = _countryCode.dialCode;
    Future.delayed(Duration.zero, () {
      _countryPicker = FlCountryCodePicker(
        favorites: ['NL', 'DE', 'EN'],
        title: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Text(
            AppLocalizations.of(
              context,
            )!.translate('country_code_choose_title'),
            style: context.textTh.titleLarge!.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        searchBarDecoration: InputDecoration(
          border: _getBorder(),
          contentPadding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 3.h),
          hintText: AppLocalizations.of(
            context,
          )!.translate('search_country_code_or_phone_code'),
          hintStyle: context.textTh.bodyMedium!.copyWith(height: 1.33),
          counterStyle: context.textTh.bodyMedium!.copyWith(
            color: context.th.primaryColorDark,
          ),
        ),
        searchBarTextStyle: context.textTh.bodyMedium!.copyWith(
          color: context.th.primaryColorDark,
        ),
        countryTextStyle: context.textTh.bodyMedium!.copyWith(
          color: context.th.primaryColorDark,
        ),
        dialCodeTextStyle: context.textTh.bodyMedium,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () async {
            final code = await _countryPicker.showPicker(
              context: context,
              pickerMaxHeight: MediaQuery.of(context).size.height * .7,
              backgroundColor: context.th.inputDecorationTheme.fillColor!,
            );

            if (code != null) {
              widget.countryController.text = code.dialCode;
              setState(() => _countryCode = code);
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: context.th.highlightColor,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(width: 0, style: BorderStyle.none),
            ),
            padding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 10.w),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 20,
                  height: 20,
                  child: ClipOval(
                    child: _countryCode.flagImage(fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _countryCode.dialCode,
                  style: TextStyle(
                    color:
                        isDark(context)
                            ? Colors.white
                            : const Color(0xFF000000),
                    fontSize: 15.sp,
                    letterSpacing: -0.4,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 9.w),
        Expanded(
          child: CustomTextField(
            controller: controller,
            keyBoardType: TextInputType.number,
            hint: '12356789',
            errorMaxLines: widget.errorMaxLines,
            validator:
                widget.validator ??
                (val) {
                  if (controller.text.isEmpty) {
                    return context.tr('please-fill-field');
                  }

                  if (controller.text.startsWith('0')) {
                    return context.tr('phone-starts-with-zero');
                  }

                  final textLen = controller.text.length;
                  if (_countryCode.dialCode == '+49') {
                    return textLen <= AppLimits.deMaxPhoneLimit.value &&
                            textLen >= AppLimits.deMinPhoneLimit.value
                        ? null
                        : context.tr('phone-is-not-correct');
                  }

                  return null;
                },
            inputFormatters: [
              _countryCode.dialCode == '+31'
                  ? AppLimits.nlPhoneLimit
                  : AppLimits.phoneLimit,
              FilteringTextInputFormatter.allow(RegExp('[0-9]')),
            ],
          ),
        ),
      ],
    );
  }
}
