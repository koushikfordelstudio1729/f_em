import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter/material.dart';

class CertificateTypeSelector extends StatelessWidget {
  final String selected;
  final List<String> options;
  final ValueChanged<String> onChanged;

  const CertificateTypeSelector({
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
        B4Medium(text: "Certificate type"),
        const SizedBox(height: 8.0),
        ...List.generate(options.length, (index) {
          final type = options[index];
          return Column(
            children: [
              InkWell(
                onTap: () => onChanged(type),
                child: Row(
                  children: [
                    Radio<String>(
                      value: type,
                      groupValue: selected,
                      onChanged: (val) => onChanged(val!),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),
                    B3Medium(text: type), // 👈 directly next to the radio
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
