import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/add_signature_widget.dart';
import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/constants/signature_constants.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/profile_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignatureTypeBottomSheet extends ConsumerWidget {
  final bool shouldOpenAddSignature;
  final bool isBulkSign;
  final FlowType flowType;
  final List<String> bulkSignEnvelopes;
  final List<Map<String, dynamic>> bulkWorkFlowDetails;

  const SignatureTypeBottomSheet(
      {super.key,
      this.shouldOpenAddSignature = true,
      this.isBulkSign = false,
      this.flowType = FlowType.initiationFlow,
      this.bulkSignEnvelopes = const [],
      this.bulkWorkFlowDetails = const []});

  List<int> _parseSignatureTypes(String? signatureTypeStr) {
    if (signatureTypeStr == null || signatureTypeStr.isEmpty) return [];
    return signatureTypeStr
        .split(',')
        .map((e) => int.tryParse(e.trim()) ?? 0)
        .where((e) => e != 0)
        .toList();
  }

  bool _hasPermission(int signatureType, ProfileDetailsEntity? profile) {
    final internalTypes = _parseSignatureTypes(profile!.signatureType);
    return internalTypes.contains(signatureType);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(signatureProvider.notifier);
    final signatureState = ref.watch(signatureProvider);
    final authState = ref.watch(authProvider);
    final profile = authState.user!.profileDetailsEntity;

    Widget buildSignatureOption(
        String title, SignatureType type, int signatureConstant) {
      final bool isEnabled = _hasPermission(signatureConstant, profile);

      if (!isEnabled) return const SizedBox.shrink();

      return Column(
        children: [
          InkWell(
            onTap: isEnabled
                ? () {
                    viewModel.updateSignatureType(type);
                    if (!shouldOpenAddSignature) {
                      viewModel.resetLocationAndReason();
                    }
                    Navigator.pop(context);

                    if (shouldOpenAddSignature) {
                      openCustomBottomSheet(
                        context: context,
                        child: AddSignatureWidget(
                          isBulkSign: isBulkSign,
                          flowType: flowType,
                          bulkSignEnvelopes: bulkSignEnvelopes,
                          bulkWorkFlowDetails: bulkWorkFlowDetails,
                        ),
                      );
                    }
                  }
                : null,
            child: Opacity(
              opacity: isEnabled ? 1.0 : 0.5,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      AppIcons.quillPenIcon,
                      width: 24,
                      height: 24,
                      colorFilter: ColorFilter.mode(
                        isEnabled
                            ? AppColors.brandPrimary600
                            : AppColors.brandNeutral400,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: H4Medium(
                        text: title,
                        color: isEnabled
                            ? AppColors.brandNeutral900
                            : AppColors.brandNeutral400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      );
    }

    if (signatureState.isLoading) return const CustomLoader();

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(12),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          H2Medium(
            text: AppLocalizations.of(context)?.choose_signature_type ??
                'Choose signature type',
            color: AppColors.brandNeutral900,
          ),
          const SizedBox(height: 12),

          // eSignature option
          buildSignatureOption(
            AppLocalizations.of(context)?.eSignature ?? 'eSignature',
            SignatureType.eSignature,
            SignatureConstants.eSignature,
          ),

          if((isBulkSign && bulkSignEnvelopes.length <= 5) || !isBulkSign)
          // PAN/Aadhaar KYC based eSign V3 option
          buildSignatureOption(
            AppLocalizations.of(context)?.pan_aadhar_kyc_based_esign_v3 ??
                'PAN/Aadhaar KYC based eSign V3',
            SignatureType.v3,
            SignatureConstants.PANAadhaarKYCBasedESignV3,
          ),
          // Aadhaar based eSign v2 option (only if not bulk sign)
          if (!isBulkSign)
            buildSignatureOption(
              AppLocalizations.of(context)?.aadhaar_based_eSign_v2 ??
                  'Aadhaar based eSign v2',
              SignatureType.v2,
              SignatureConstants.AadhaarBasedESignV2,
            ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
