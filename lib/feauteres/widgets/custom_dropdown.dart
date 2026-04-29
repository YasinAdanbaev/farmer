import 'package:farmer/core/extensions.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDropDown extends StatefulWidget {
  const CustomDropDown({
    super.key,
    required this.items,
    required this.onChanged,
    this.defaultValue,
  });

  final List<String> items;
  final Function(String) onChanged;
  final String? defaultValue;

  @override
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
  late final List<String> items;
  late String? selectedValue;
  bool isExpanded = false;

  @override
  void initState() {
    items = widget.items;
    selectedValue =
        widget.defaultValue != null
            ? widget.defaultValue!
            : items.isEmpty
            ? null
            : items[0];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2(
        isExpanded: true,
        hint: Row(
          children: [
            Expanded(
              child: Text(
                context.tr('select-item'),
                style: context.textTh.bodyLarge,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        items:
            items
                .map(
                  (item) => DropdownMenuItem<String>(
                    value: item,
                    child: Text(
                      item,
                      style: context.textTh.bodyLarge!.copyWith(
                        color: context.th.primaryColorDark,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                .toList(),
        value: selectedValue,
        onChanged: (value) {
          setState(() {
            selectedValue = value as String;
          });
          widget.onChanged(value as String);
        },
        onMenuStateChange: (menuState) {
          setState(() {
            isExpanded = !isExpanded;
          });
        },
        iconStyleData: IconStyleData(
          icon: Icon(
            isExpanded
                ? CupertinoIcons.chevron_up
                : CupertinoIcons.chevron_down,
          ),
          iconSize: 16,
          iconEnabledColor: Theme.of(context).primaryColor,
          iconDisabledColor: Theme.of(context).primaryColor,
        ),
        buttonStyleData: ButtonStyleData(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: context.th.inputDecorationTheme.fillColor,
          ),
          elevation: 0,
          height: 48.h,
          padding: const EdgeInsets.only(left: 14, right: 14),
        ),
        menuItemStyleData: MenuItemStyleData(
          height: 48.h,
          padding: const EdgeInsets.only(left: 14, right: 14),
        ),
        dropdownStyleData: DropdownStyleData(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: context.th.inputDecorationTheme.fillColor,
          ),
          maxHeight: 200,
          padding: null,
          elevation: 8,
          offset: const Offset(0, -10),
          scrollbarTheme: ScrollbarThemeData(
            radius: const Radius.circular(40),
            thickness: WidgetStateProperty.all(6),
            thumbVisibility: WidgetStateProperty.all(true),
          ),
        ),
      ),
    );
  }
}
