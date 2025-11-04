import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/term_condition_text/app/views/term_condition_text.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/claim_commission/app/views/claim_commission_bank_account_details_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ClaimCommissionNoticePage extends ConsumerWidget {
  const ClaimCommissionNoticePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bulletPoints = [
      "Base Commission amount is shown under eligible to claim.",
      "If you are registered under GST, please raise the invoice for Base commission plus GST.",
      "If you are unregistered (not registered) under GST, please raise the invoice for Base commission.",
      "On claim request Base commission will be paid immediately post deducting 2% of TDS on base commission.",
      "GST amount will be paid later once the GST credit will be reflected in GST portal.",
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: SvgPicture.asset(
                    AppIcons.leftArrowIcon,
                    width: 24,
                    height: 24,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      H1Medium(text: 'Notice'),
                      const SizedBox(height: 24),
                      ...bulletPoints
                          .map((text) => _buildBulletPoint(text))
                          .toList(),
                    ],
                  ),
                ),
              ),
              const TermsAndConditionsText(),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: SolidButtonWidget(
                      label: 'I understand',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const ClaimCommissionBankAccountDetailsPage(),
                          ),
                        );
                      },
                      isEnabled: true,
                      isLoading: false,
                      backgroundColor: AppColors.brandPrimary600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const FooterWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: SvgPicture.asset(
              AppIcons.checkCircleIcon,
              width: 20,
              height: 20,
              colorFilter: const ColorFilter.mode(
                AppColors.stateGreen500,
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: B3Medium(text: text),
          ),
        ],
      ),
    );
  }
}
