import 'package:flutter/material.dart';

class CheckboxFormField extends FormField<bool> {
  CheckboxFormField({
    super.key,
    required BuildContext context,
    void Function(bool?)? onChanged,
    bool value = false,
    Widget? title,
    super.onSaved,
    super.validator,
    bool super.initialValue = false,
    Color? checkColor,
    WidgetStateProperty<Color?>? fillColor,
    VisualDensity? visualDensity,
  }) : super(
          builder: (FormFieldState<bool> state) {
            WidgetsBinding.instance.addPostFrameCallback(
              (_) {
                if (state.mounted) {
                  state.didChange(value);
                }
              },
            );

            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Checkbox(
                      value: value,
                      onChanged: onChanged,
                      isError: state.hasError,
                      checkColor: checkColor,
                      fillColor: fillColor,
                      visualDensity: visualDensity,
                    ),
                    Expanded(
                      child: title ?? const SizedBox(),
                    ),
                  ],
                ),
                if (state.hasError) ...[
                  const SizedBox(height: 6),
                  Container(
                    constraints: const BoxConstraints(
                      minHeight: 16.0,
                      maxHeight: 40.0,
                    ),
                    padding: const EdgeInsets.only(left: 20, right: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            state.errorText ?? '',
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            style: const TextStyle(
                              fontSize: 13.0,
                              fontWeight: FontWeight.w400,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ]
              ],
            );
          },
        );
}
