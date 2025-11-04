import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/signature_type_bottomsheet_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SignatureHeader extends ConsumerWidget {
  final FlowType flowType;
  final bool isBulkSign;

  const SignatureHeader({
    super.key,
    required this.flowType,
    this.isBulkSign = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(signatureProvider);

    String getTitle(SignatureType type) {
      switch (type) {
        case SignatureType.eSignature:
          return AppLocalizations.of(context)?.eSignature ?? 'eSignature';
        case SignatureType.v2:
          return AppLocalizations.of(context)?.aadhaar_based_eSign_v2 ??
              'Aadhaar based eSign v2';
        case SignatureType.v3:
          return AppLocalizations.of(context)?.pan_aadhar_kyc_based_esign_v3 ??
              'PAN/Aadhaar KYC based eSign V3';
      }
    }

    return GestureDetector(
      onTap: () {
        openCustomBottomSheet(
          context: context,
          child: SignatureTypeBottomSheet(
            shouldOpenAddSignature: false,
            flowType: flowType,
            isBulkSign: isBulkSign,
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                H3Medium(
                  text: getTitle(state.signatureType),
                  color: AppColors.brandNeutral900,
                ),
                const SizedBox(width: 8),
                SvgPicture.asset(
                  AppIcons.downArrowIcon,
                  height: 24.0,
                  width: 24.0,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
