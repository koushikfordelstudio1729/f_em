import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CustomerTableHeader extends StatelessWidget {
  const CustomerTableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.accentIndigo50,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
        ),
      ),
      child: Row(
        children: [
          _buildHeaderCell('Name', 120),
          _buildHeaderCell('Status', 100),
          _buildHeaderCellWithInfo('Action', 120),
          _buildHeaderCell('Email ID', 220),
          _buildHeaderCell('Mobile No.', 120),
          _buildHeaderCell('Subscription details', 150),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String title, double width) {
    return SizedBox(
      width: width,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.grey[700],
        ),
      ),
    );
  }

  Widget _buildHeaderCellWithInfo(String title, double width) {
    return SizedBox(
      width: width,
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            Icons.info_outline,
            size: 16,
            color: Colors.grey[500],
          ),
        ],
      ),
    );
  }
}
