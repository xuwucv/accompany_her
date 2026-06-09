import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/app_radius.dart';
import '../../theme/app_spacing.dart';

class AppDropdownOption<T> {
  const AppDropdownOption({required this.value, required this.label});

  final T value;
  final String label;
}

class AppDropdownField<T> extends StatelessWidget {
  const AppDropdownField({
    required this.valueListenable,
    required this.options,
    required this.labelText,
    required this.onChanged,
    this.validator,
    super.key,
  });

  final ValueListenable<T?> valueListenable;
  final List<AppDropdownOption<T>> options;
  final String labelText;
  final ValueChanged<T?> onChanged;
  final FormFieldValidator<T>? validator;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return DropdownButtonFormField2<T>(
          valueListenable: valueListenable,
          isExpanded: true,
          decoration: InputDecoration(labelText: labelText),
          buttonStyleData: const FormFieldButtonStyleData(
            padding: EdgeInsets.only(right: AppSpacing.sm),
          ),
          iconStyleData: const IconStyleData(
            icon: Icon(Icons.keyboard_arrow_down),
          ),
          dropdownStyleData: DropdownStyleData(
            width: constraints.maxWidth,
            maxHeight: 280,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
          ),
          menuItemStyleData: const MenuItemStyleData(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
          ),
          selectedItemBuilder: (context) {
            return [
              for (final option in options)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    option.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ];
          },
          items: [
            for (final option in options)
              DropdownItem<T>(
                value: option.value,
                child: Text(
                  option.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          validator: validator,
          onChanged: onChanged,
        );
      },
    );
  }
}
