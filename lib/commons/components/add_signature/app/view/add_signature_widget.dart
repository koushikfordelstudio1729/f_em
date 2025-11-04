import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/bulk_sign_widgets/bulksign_envelopes_list.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/e_signature_widget.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/header_widget.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/v2_signature_widget.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/v3_signature_widget.dart';
import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddSignatureWidget extends ConsumerWidget {
  final bool isBulkSign;
  final FlowType flowType;

  final List<String> bulkSignEnvelopes;
  final List<Map<String, dynamic>> bulkWorkFlowDetails;
  const AddSignatureWidget(
      {super.key,
      required this.isBulkSign,
      this.flowType = FlowType.initiationFlow,
      this.bulkSignEnvelopes = const [],
      this.bulkWorkFlowDetails = const []});

  Widget _getSignatureWidget(SignatureType type) {
    switch (type) {
      case SignatureType.eSignature:
        return ESignatureWidget(
          onSignatureCreated: (signature) {},
          isBulkSign: isBulkSign,
          flowType: flowType,
          bulkWorkFlowDetails: bulkWorkFlowDetails,
        );
      case SignatureType.v2:
        return V2SignatureWidget(
          flowType: flowType,
        );
      case SignatureType.v3:
        return V3SignatureWidget(
          flowType: flowType,
          isBulkSign: isBulkSign,
          bulkWorkFlowDetails: bulkWorkFlowDetails,
        );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(signatureProvider);
    final selectedType = state.signatureType;

    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.height < 700;

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // B3Regular(text: flowType.name),
              const SizedBox(height: 12),
              SignatureHeader(
                flowType: flowType,
                isBulkSign: isBulkSign,
              ),
              if (isBulkSign)
                _getBulkSigningWidget(context, bulkSignEnvelopes,
                    isSmallScreen: isSmallScreen),
              const SizedBox(height: 10),
              Expanded(
                child: _getSignatureWidget(selectedType),
              ),
            ],
          ),
          if (state.isLoading) const BackdropLoader(),
        ],
      ),
    );
  }

  Widget _getBulkSigningWidget(
    BuildContext context,
    List<String> bulkSignEnvelopes, {
    bool isSmallScreen = false,
  }) {
    int size = bulkSignEnvelopes.length;

    return Padding(
        padding: isSmallScreen
            ? const EdgeInsets.fromLTRB(12, 6, 12, 6)
            : const EdgeInsets.fromLTRB(16, 10, 16, 10),
        child: Container(
          padding: isSmallScreen
              ? const EdgeInsets.fromLTRB(10, 8, 10, 8)
              : const EdgeInsets.fromLTRB(12, 10, 12, 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: AppColors.brandPrimary50,
          ),
          child: Row(
            children: [
              B3Medium(
                text: 'Signing $size envelopes',
                color: AppColors.brandPrimary800,
              ),
              const Spacer(),
              InkWell(
                onTap: () {
                  openCustomBottomSheet(
                      context: context,
                      child: BulksignEnvelopesList(
                        bulkSignEnvelopes: bulkSignEnvelopes,
                      ));
                },
                child: B4Medium(
                  text: 'View details',
                  color: AppColors.brandPrimary700,
                ),
              )
            ],
          ),
        ));
  }
}
