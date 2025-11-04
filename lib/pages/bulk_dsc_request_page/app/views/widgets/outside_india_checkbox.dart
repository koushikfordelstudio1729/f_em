import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';

class OutsideIndiaCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const OutsideIndiaCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CustomCheckbox(
      isChecked: value,
      onTap: () => onChanged(!value),
      text: "Residing outside India",
      size: 24.0,
    );
  }
}
