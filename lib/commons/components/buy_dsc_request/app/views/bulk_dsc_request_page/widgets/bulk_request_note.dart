import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_address_info/buy_dsc_foreign_address_info.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/bulk_dsc_request_page/app/views/bulk_dsc_request_page.dart';

class BulkRequestNote extends StatelessWidget {
  const BulkRequestNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        children: [
          B3Regular(
            text: 'Want to buy DSC in bulk? ',
            color: AppColors.brandNeutral600,
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const BulkDscRequestPage(),
                ),
              );
            },
            child: B3Regular(
              text: 'Raise a request',
              color: AppColors.brandPrimary600,
            ),
          ),
        ],
      ),
    );
  }
}
