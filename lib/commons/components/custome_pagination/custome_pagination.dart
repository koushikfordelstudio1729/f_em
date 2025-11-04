import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/refer_emudhra_sign/app/views/utils/pagination_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomePagination extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final VoidCallback? onPreviousPage;
  final VoidCallback? onNextPage;
  final Function(int) onPageTap;

  const CustomePagination({
    super.key,
    required this.currentPage,
    required this.totalPages,
    this.onPreviousPage,
    this.onNextPage,
    required this.onPageTap,
  });

  @override
  Widget build(BuildContext context) {
    final visiblePages =
        PaginationUtils.getVisiblePages(currentPage, totalPages);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildNavigationButton(
            icon: AppIcons.leftArrowIcon,
            isEnabled: currentPage > 1,
            onTap: onPreviousPage,
          ),
          const SizedBox(width: 8),
          ...visiblePages.map((pageNumber) {
            if (pageNumber == -1) {
              return _buildEllipsis();
            }
            return _buildPageButton(pageNumber);
          }),
          const SizedBox(width: 8),
          _buildNavigationButton(
            icon: AppIcons.rightArrowIcon,
            isEnabled: currentPage < totalPages,
            onTap: onNextPage,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButton({
    required String icon,
    required bool isEnabled,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: SvgPicture.asset(
            icon,
            width: 16,
            height: 16,
            color: isEnabled ? Colors.grey[600] : Colors.grey[300],
          ),
        ),
      ),
    );
  }

  Widget _buildPageButton(int pageNumber) {
    final isCurrentPage = pageNumber == currentPage;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      child: GestureDetector(
        onTap: () => onPageTap(pageNumber),
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color:
                  isCurrentPage ? AppColors.brandPrimary600 : Colors.grey[300]!,
            ),
            color: isCurrentPage ? AppColors.brandPrimary50 : Colors.white,
          ),
          child: Center(
            child: Text(
              '$pageNumber',
              style: TextStyle(
                color: isCurrentPage
                    ? AppColors.brandPrimary600
                    : Colors.grey[600],
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEllipsis() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Text(
            '...',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
