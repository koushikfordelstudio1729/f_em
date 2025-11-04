import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/signing_orders/signing_order_remarks_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../../../commons/theming/text_styles.dart';
import '../../../../../domain/entities/signing_order_entities/initiator_entity.dart';

class SigningOrderRecalledWidget extends StatelessWidget {
  final InitiatorEntity? initiatorEntity;
  final String emailId;
  final String name;
  final String date;
  final String remarks;
  const SigningOrderRecalledWidget(
      {super.key,
      required this.initiatorEntity,
      required this.name,
      required this.emailId,
      required this.date,
      required this.remarks});

  @override
  Widget build(BuildContext context) {
    
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(27, 75, 185, 0.12),
              offset: Offset(0, 8),
              blurRadius: 32,
              spreadRadius: 0,
            ),
          ]),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
              height: 20,
              padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
              decoration: BoxDecoration(
                color: AppColors.accentIndigo100,
                borderRadius: BorderRadius.circular(32),
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromRGBO(27, 75, 185, 0.2),
                    blurRadius: 13,
                    spreadRadius: 0,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: B4Medium(
                text: AppLocalizations.of(context)!.recalled ?? 'Recalled',
                color: AppColors.accentIndigo800,
              )),
          const SizedBox(
            height: 12,
          ),
          B4Medium(
            text:
                '${AppLocalizations.of(context)!.recalled_by ?? 'Recalled by'} $name  $emailId on $date',
            color: AppColors.brandNeutral900,
          ),
          const SizedBox(
            height: 12,
          ),
          SigningOrderRemarksWidget(remarks: remarks)
        ],
      ),
    );
  }
}
