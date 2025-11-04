import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter/material.dart';

class ValiditySelector extends StatelessWidget {
  final String selected;
  final List<String> options;
  final ValueChanged<String> onChanged;

  const ValiditySelector({
    super.key,
    required this.selected,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B4Medium(text: "Validity"),
        const SizedBox(height: 8.0),
        ...List.generate(options.length, (index) {
          final validity = options[index];
          return Column(
            children: [
              InkWell(
                onTap: () => onChanged(validity),
                child: Row(
                  children: [
                    Radio<String>(
                      value: validity,
                      groupValue: selected,
                      onChanged: (val) => onChanged(val!),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),
                    B3Medium(text: validity),
                  ],
                ),
              ),
              if (index != options.length - 1) const SizedBox(height: 14.0),
            ],
          );
        }),
      ],
    );
  }
}
