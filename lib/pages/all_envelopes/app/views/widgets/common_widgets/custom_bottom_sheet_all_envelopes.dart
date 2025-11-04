import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomBottomSheet extends StatelessWidget {
  final List<BottomSheetItem> items;

  CustomBottomSheet({required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min, // Shrinks to fit content
      children: [
        Container(
          width: 40,
          height: 4,
          margin: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: Colors.grey[400],
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return ListTile(
              // leading: Icon(item.icon, color: item.color),
              leading: SvgPicture.asset(item.icon),
              title: Row(
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 8), // Adjust the spacing as needed
                  
                ],
              ),
              onTap: item.onTap,
            );
          },
        ),
      ],
    );
  }
}

class BottomSheetItem {
  final String title;
  final String icon;
  
  final VoidCallback? onTap;
  

  BottomSheetItem({
    required this.title,
    required this.icon,
    
    this.onTap,
  });
}
