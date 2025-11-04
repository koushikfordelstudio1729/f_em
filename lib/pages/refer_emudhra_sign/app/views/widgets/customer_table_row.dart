import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CustomerTableRow extends StatelessWidget {
  final Map<String, dynamic> customer;
  final bool isResendingEmail;
  final Function(String) onResendEmail;

  const CustomerTableRow({
    super.key,
    required this.customer,
    required this.isResendingEmail,
    required this.onResendEmail,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey[200]!),
        ),
      ),
      child: Row(
        children: [
          _buildDataCell(customer['name'], 120),
          _buildStatusCell(customer['status'], 100),
          _buildActionCell(customer['status'], customer['email'], 120),
          const SizedBox(width: 20),
          _buildDataCell(customer['email'], 220),
          _buildDataCell(customer['phone'], 120),
          _buildDataCell('-', 150, isPlaceholder: true),
        ],
      ),
    );
  }

  Widget _buildDataCell(String text, double width,
      {bool isPlaceholder = false}) {
    return SizedBox(
      width: width,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          color: isPlaceholder ? Colors.grey[500] : Colors.black87,
        ),
      ),
    );
  }

  Widget _buildStatusCell(String status, double width) {
    return SizedBox(
      width: width,
      child: status.isNotEmpty
          ? Text(
              status,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            )
          : Text(
              '-',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
    );
  }

  Widget _buildActionCell(String status, String email, double width) {
    return SizedBox(
      width: width,
      child: status.isEmpty
          ? SolidButtonWidget(
              label: "Resend email",
              onPressed: () => onResendEmail(email),
              isEnabled: !isResendingEmail,
              isLoading: isResendingEmail,
              backgroundColor: AppColors.brandPrimary600,
            )
          : Text(
              '-',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
    );
  }
}
