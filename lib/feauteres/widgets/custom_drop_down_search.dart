import 'package:dropdown_search/dropdown_search.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomDropDownSearch extends StatefulWidget {
  const CustomDropDownSearch({
    super.key,
    required this.items,
    this.onSelected,
    this.validator,
  });

  final List<String> items;
  final void Function(String?)? onSelected;
  final String? Function(String?)? validator;

  @override
  State<CustomDropDownSearch> createState() => _CustomDropDownSearchState();
}

class _CustomDropDownSearchState extends State<CustomDropDownSearch> {
  Widget userModelPopupItem(
    BuildContext context,
    String item,
    bool isDisabled,
    bool isSelected,
  ) {
    return Container(
      decoration: !isSelected
          ? null
          : BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Colors.green.shade100,
            ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            selected: isSelected,
            title: Text(
              item,
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Divider(height: 1),
        ],
      ),
    );
  }

  final _border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: const BorderSide(
      color: Colors.transparent,
      width: 1,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return DropdownSearch<String>(
      items: (filter, t) => widget.items,
      onSelected: widget.onSelected,
      autoValidateMode: AutovalidateMode.always,
      validator: widget.validator ??
          (val) {
            if (val == null || val.isEmpty) {
              return context.tr('Талааны толтурунуз');
            }
            return null;
          },
      decoratorProps: DropDownDecoratorProps(
        baseStyle: TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.bgBlack,
          border: _border,
          focusedBorder: _border,
          enabledBorder: _border,
          errorBorder: _border.copyWith(
            borderSide: BorderSide(color: AppColors.inputError),
          ),
          focusedErrorBorder: _border.copyWith(
            borderSide: BorderSide(color: AppColors.inputError),
          ),
          disabledBorder: _border,
        ),
      ),
      popupProps: PopupProps.modalBottomSheet(
        showSelectedItems: true,
        showSearchBox: true,
        itemBuilder: userModelPopupItem,
        searchFieldProps: TextFieldProps(
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        containerBuilder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: child,
          );
        },
        suggestionsProps: SuggestionsProps(
          showSuggestions: true,
          items: (us) {
            return us.where((e) => e.contains("Mrs")).toList();
          },
        ),
      ),
    );
  }
}
