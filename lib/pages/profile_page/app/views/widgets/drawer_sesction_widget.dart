import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DrawerSectionWidget extends StatefulWidget {
  final String iconPath;
  final String label;
  final Map<String, VoidCallback> items;

  const DrawerSectionWidget({
    super.key,
    required this.iconPath,
    required this.label,
    required this.items,
  });

  @override
  State<DrawerSectionWidget> createState() => DrawerSectionWidgetState();
}

class DrawerSectionWidgetState extends State<DrawerSectionWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => setState(() => _isExpanded = !_isExpanded),
          child: Container(
            height: 48,
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(widget.iconPath, width: 24, height: 24),
                const SizedBox(width: 20),
                Expanded(
                  child: H4Medium(
                    text: widget.label,
                    color: AppColors.brandNeutral900,
                  ),
                ),
                Icon(
                  _isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: AppColors.brandNeutral600,
                ),
              ],
            ),
          ),
        ),
        if (_isExpanded)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: widget.items.entries
                .map((entry) => Container(
                  height: 48,
                  padding: const EdgeInsets.all(12),
                  child: GestureDetector(
                    onTap: entry.value,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          width: 24,
                          height: 24,
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: H4Medium(
                            text: entry.key,
                            color: AppColors.brandNeutral800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ))
                .toList(),
          ),
      ],
    );
  }
}