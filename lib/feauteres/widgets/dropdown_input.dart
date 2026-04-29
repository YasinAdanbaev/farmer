import 'package:farmer/core/extensions.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// A generic dropdown input widget.
///
/// T indicates the dropdown item type.
/// Use [menuStringGenerator] to generate String values
/// to represent item.
class DropdownInput<T> extends StatefulWidget {
  const DropdownInput({
    required this.onChanged,
    required this.items,
    this.filled = true,
    this.menuStringGenerator,
    this.dropdownListItems,
    this.borderColor = Colors.transparent,
    this.validator,
    this.hint,
    this.initialValueIndex,
    this.fillColor,
    this.dropdownElevation = 8,
    this.buttonBorderRadius,
    this.buttonBorder,
    this.border,
    this.disabled = false,
    this.customButtonGenerator,
    this.enabledSelector,
    super.key,
  }) : assert(
         menuStringGenerator != null || dropdownListItems != null,
         "Either menuStringGenerator or itemsFactory must be provided",
       );

  final String Function(T item)? menuStringGenerator;
  final int dropdownElevation;
  final List<T> items;
  final Function(T? item) onChanged;
  final String? Function(T? value)? validator;
  final String? hint;
  final int? initialValueIndex;
  final bool filled;
  final Color? fillColor;
  final Color borderColor;
  final List<DropdownMenuItem<T>>? dropdownListItems;
  final OutlineInputBorder? border;
  final BoxBorder? buttonBorder;
  final BorderRadiusGeometry? buttonBorderRadius;
  final bool disabled;
  final Widget Function(T?)? customButtonGenerator;
  final bool Function(T item)? enabledSelector;

  @override
  State<DropdownInput<T>> createState() => _DropdownInputState<T>();
}

class _DropdownInputState<T> extends State<DropdownInput<T>> {
  T? _selectedValue;
  bool isExpanded = false;
  late final _border =
      widget.border == null
          ? OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: widget.borderColor),
          )
          : widget.border!;

  @override
  void initState() {
    if (widget.initialValueIndex != null &&
        widget.initialValueIndex! >= 0 &&
        widget.items.length > widget.initialValueIndex!) {
      final item = widget.items[widget.initialValueIndex!];
      _selectedValue = item;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onChanged(item);
      });
    }

    super.initState();
  }

  @override
  void didUpdateWidget(covariant DropdownInput<T> oldWidget) {
    if (!widget.items.contains(_selectedValue)) {
      _selectedValue = null;
    }

    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField2<T>(
      validator: widget.validator,
      customButton: widget.customButtonGenerator?.call(_selectedValue),
      isExpanded: true,
      hint:
          widget.hint == null
              ? null
              : Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.hint!,
                      style: context.textTh.bodyMedium!.copyWith(
                        fontSize: 16.sp,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.zero,
        isDense: true,
        errorBorder: _border.copyWith(
          borderSide: const BorderSide(color: Colors.red),
        ),
        border: _border,
        enabledBorder: _border,
        filled: widget.filled,
        fillColor:
            widget.disabled
                ? context
                    .th
                    .inputDecorationTheme
                    .disabledBorder!
                    .borderSide
                    .color
                : widget.fillColor,
      ),
      items:
          widget.dropdownListItems ??
          List.generate(widget.items.length, (index) {
            final isEnabled =
                widget.enabledSelector == null
                    ? true
                    : widget.enabledSelector!(widget.items[index]);

            return DropdownMenuItem<T>(
              value: widget.items[index],
              enabled: isEnabled,
              child: Text(
                widget.menuStringGenerator!(widget.items[index]),
                style: context.textTh.bodyLarge!.copyWith(
                  color: isEnabled ? context.th.primaryColorDark : Colors.grey,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }),
      value: _selectedValue,
      onChanged: (value) {
        setState(() => _selectedValue = value);
        widget.onChanged(value);
      },
      onMenuStateChange: (menuState) {
        setState(() => isExpanded = !isExpanded);
      },
      iconStyleData: IconStyleData(
        icon: const Icon(CupertinoIcons.chevron_up_chevron_down),
        iconSize: 16,
        iconEnabledColor: Theme.of(context).primaryColor,
        iconDisabledColor: Theme.of(context).primaryColor,
      ),
      buttonStyleData: ButtonStyleData(
        decoration: BoxDecoration(
          borderRadius:
              widget.buttonBorderRadius ?? BorderRadius.circular(12.r),
          border: widget.buttonBorder,
          color: widget.disabled ? Colors.grey.shade100 : widget.fillColor,
        ),
        elevation: 0,
        height: 42.h,
        padding: const EdgeInsets.symmetric(horizontal: 14),
      ),
      menuItemStyleData: const MenuItemStyleData(
        height: 40,
        padding: EdgeInsets.symmetric(horizontal: 14),
      ),
      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: context.th.inputDecorationTheme.fillColor,
        ),
        maxHeight: 200,
        padding: null,
        elevation: widget.dropdownElevation,
        offset: const Offset(0, -10),
        scrollbarTheme: ScrollbarThemeData(
          radius: const Radius.circular(40),
          thickness: WidgetStateProperty.all(6),
          thumbVisibility: WidgetStateProperty.all(true),
        ),
      ),
    );
  }
}
