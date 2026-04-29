import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/routes/route_aware_widget.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

class CustomKeyboard extends StatefulWidget {
  const CustomKeyboard({
    required this.onCompleted,
    this.customKey,
    this.validator,
    this.useSafeArea = true,
    super.key,
  });

  final String? Function(String?)? validator;

  /// Callback function that will be called when the user has completed
  /// the input.
  final void Function(String) onCompleted;

  /// Custom key to be placed on the bottom right og the keyboard.
  /// If not provided, the default is a SizedBox.
  final Widget? customKey;

  final bool useSafeArea;

  @override
  State<CustomKeyboard> createState() => _CustomKeyboardState();
}

class _CustomKeyboardState extends RouteAwareWidget<CustomKeyboard> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  final _placeholder = Container(
    width: 8,
    height: 8,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(width: 1, color: AppColors.dhbBlue),
    ),
  );
  final _obscureChar = Container(
    width: 8,
    height: 8,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: AppColors.dhbBlue,
      border: Border.all(width: 1, color: AppColors.dhbBlue),
    ),
  );
  late final _defaultKeys = [
    _createKey(1),
    _createKey(2),
    _createKey(3),
    _createKey(4),
    _createKey(5),
    _createKey(6),
    _createKey(7),
    _createKey(8),
    _createKey(9),
    Material(
      color: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: InkWell(
        borderRadius: BorderRadius.circular(10.r),
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        overlayColor: WidgetStateProperty.all(Colors.white12),
        enableFeedback: true,
        hoverDuration: const Duration(seconds: 1),
        onTap: () {
          _controller.delete();
        },
        child: Container(
          alignment: Alignment.center,
          child: const Icon(Icons.backspace_outlined, color: Colors.white),
        ),
      ),
    ),
    _createKey(0),
  ];

  @override
  void didPushNext() => _controller.clear();

  Widget _createKey(int num) {
    return Material(
      color: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: InkWell(
        borderRadius: BorderRadius.circular(10.r),
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        overlayColor: WidgetStateProperty.all(Colors.white12),
        enableFeedback: true,
        hoverDuration: const Duration(seconds: 1),
        onTap: () {
          _controller.text += num.toString();
        },
        child: Container(
          alignment: Alignment.center,
          color: Colors.transparent,
          child: Text(
            num.toString(),
            style: context.textTh.headlineMedium!.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _createKeyRow(List<Widget> keys) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: keys.map((e) => Expanded(child: e)).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 85.h,
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Form(
            key: _formKey,
            child: Pinput(
              controller: _controller,
              validator: widget.validator,
              animationDuration: Duration.zero,
              length: 5,
              obscureText: true,
              preFilledWidget: _placeholder,
              obscuringWidget: _obscureChar,
              readOnly: true,
              onCompleted: (value) {
                if (_formKey.currentState!.validate()) {
                  widget.onCompleted(value);
                } else {
                  _controller.clear();
                }
              },
            ),
          ),
        ),
        10.verticalSpace,
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: context.th.primaryColor,
              borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
            ),
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
            child: SafeArea(
              bottom: widget.useSafeArea,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(child: _createKeyRow(_defaultKeys.sublist(0, 3))),
                  Expanded(child: _createKeyRow(_defaultKeys.sublist(3, 6))),
                  Expanded(child: _createKeyRow(_defaultKeys.sublist(6, 9))),
                  Expanded(
                    child: _createKeyRow([
                      ..._defaultKeys.sublist(9, 11),
                      widget.customKey != null
                          ? widget.customKey!
                          : const SizedBox(),
                    ]),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
