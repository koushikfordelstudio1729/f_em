import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/refer_dsc_partner_portal/app/providers/refer_dsc_partner_portal_provider.dart';
import 'package:em_signer_flutter/pages/refer_dsc_partner_portal/app/views/widgets/partner_portal_application_details_form.dart';
import 'package:em_signer_flutter/pages/refer_dsc_partner_portal/app/views/widgets/partner_portal_certificate_options_form.dart';
import 'package:em_signer_flutter/pages/refer_dsc_partner_portal/app/views/widgets/partner_portal_commission_widget.dart';
import 'package:em_signer_flutter/pages/refer_dsc_partner_portal/app/views/widgets/partner_portal_product_price_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class ReferDscPartnerPortalPage extends ConsumerStatefulWidget {
  const ReferDscPartnerPortalPage({super.key});

  @override
  ConsumerState<ReferDscPartnerPortalPage> createState() => _ReferDscPartnerPortalPageState();
}

class _ReferDscPartnerPortalPageState extends ConsumerState<ReferDscPartnerPortalPage> {
  
    @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(referDscPartnerPortalProvider.notifier).init();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final viewModel = ref.read(referDscPartnerPortalProvider.notifier);
    final state = ref.watch(referDscPartnerPortalProvider);

    if (state.isLoading) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: BackdropLoader()),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: SvgPicture.asset(
                    AppIcons.leftArrowIcon,
                    width: 24,
                    height: 24,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: H1Medium(
                  text: 'Refer DSC application',
                  color: AppColors.brandNeutral900,
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildClassInfo(),
                      const SizedBox(height: 16),
                      const PartnerPortalApplicationDetailsForm(),
                      const SizedBox(height: 16),
                      const PartnerPortalCertificateOptionsForm(),
                      const SizedBox(height: 16),
                      const PartnerPortalProductPriceWidget(),
                      const SizedBox(height: 16),
                      const PartnerPortalCommissionWidget(),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButtonWidget(
                    label: "Cancel",
                    onPressed: viewModel.handleCancel,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SolidButtonWidget(
                    label: "Proceed",
                    isEnabled: viewModel.isFormValid(),
                    onPressed: viewModel.handleProceed,
                  ),
                ),
              ],
            ),
          ),
          const FooterWidget(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildClassInfo() => Container(
        width: double.infinity,
        decoration: ShapeDecoration(
          color: AppColors.brandSecondary50,
          shape: DashedBorder(
            color: AppColors.brandSecondary300,
            strokeWidth: 1,
            dashWidth: 5,
            dashSpace: 3,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: B3Regular(
            text: 'Class type: Class 3   |   User type: Organisation',
            color: AppColors.brandNeutral900,
          ),
        ),
      );
}
