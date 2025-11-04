import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:flutter/material.dart';

class ApplicantInfoCardWidget extends StatelessWidget {
  final String name;
  final String email;
  final String mobile;
  final VoidCallback? onTap;

  const ApplicantInfoCardWidget({
    super.key,
    required this.name,
    required this.email,
    required this.mobile,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomInfoCard(
        items: [
          InfoItem(
            label: 'Name',
            value: name.isNotEmpty ? name : 'Not provided',
          ),
          InfoItem(
            label: 'Email',
            value: email.isNotEmpty ? email : 'Not provided',
          ),
          InfoItem(
            label: 'Mobile',
            value: mobile.isNotEmpty ? mobile : 'Not provided',
          ),
        ],
      ),
    );
  }
}
