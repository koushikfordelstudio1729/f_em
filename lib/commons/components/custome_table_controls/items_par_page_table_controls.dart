import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ItemsParPageTableControls extends StatelessWidget {
  final int itemsPerPage;
  final VoidCallback onItemsPerPageTap;
  final VoidCallback? onExportTap;

  const ItemsParPageTableControls({
    super.key,
    required this.itemsPerPage,
    required this.onItemsPerPageTap,
    this.onExportTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Showing',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: onItemsPerPageTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFE5E5E5)),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                B4Medium(text: "$itemsPerPage"),
                const SizedBox(width: 4),
                SvgPicture.asset(
                  AppIcons.downArrowIcon,
                  width: 16,
                  height: 16,
                ),
              ],
            ),
          ),
        ),
        if (onExportTap != null)
        const SizedBox(width: 8),
        if (onExportTap != null)
        GestureDetector(  
          onTap: onExportTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFE5E5E5)),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  AppIcons.exportIcon,
                  width: 16,
                  height: 16,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
