import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class SignPendingRequestsHeader extends StatelessWidget {
  final int selectedIndex;
  final void Function(int index) onTabChanged;

  const SignPendingRequestsHeader({
    super.key,
    required this.selectedIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Row(
        children: [
          _buildTab("Pending", 0),
          _buildTab("History", 1),
        ],
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    final bool isSelected = selectedIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => onTabChanged(index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 9),
            B3Medium(
              text: title,
              color: isSelected ? AppColors.brandPrimary600 : AppColors.brandNeutral500,
            ),
            const SizedBox(height: 9),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 2,
              width: 166,
              color: isSelected
                  ? AppColors.brandPrimary600
                  : AppColors.brandNeutral500,
            ),
          ],
        ),
      ),
    );
  }
}
