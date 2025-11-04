import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EstampingAccordion extends StatefulWidget {
  final Widget child;
  final String title;

  const EstampingAccordion(
      {super.key, required this.child, required this.title});

  @override
  State<EstampingAccordion> createState() => _EstampingAccordionState();
}

class _EstampingAccordionState extends State<EstampingAccordion> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      // Apply border only when expanded
      decoration: BoxDecoration(
        border: isExpanded
            ? Border.all(
                color: AppColors.brandNeutral300,
                width: 1.0) // Border when expanded
            : null, // No border when collapsed
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            child: Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: AppColors.brandNeutral100,
                borderRadius: isExpanded
                    ? const BorderRadius.only(
                        topLeft: Radius.circular(8.0),
                        topRight: Radius.circular(8.0),
                      )
                    : BorderRadius.circular(8.0),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(AppIcons.allDocumentNewAuto),
                  const SizedBox(width: 8.0),
                  Expanded(
                    child: B3Bold(text: widget.title),
                  ),
                  SvgPicture.asset(
                    isExpanded ? AppIcons.upArrowIcon : AppIcons.downArrowIcon,
                    width: 20,
                    height: 20,
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: isExpanded
                ? widget.child
                : const SizedBox(height: 0), // Use SizedBox when collapsed
          ),
        ],
      ),
    );
  }
}
