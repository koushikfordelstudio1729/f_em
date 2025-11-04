import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/kyc_application_card/kyc_application_card_bottomsheet.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/components/kyc_application_card/kyc_application_card.dart';
import 'package:em_signer_flutter/commons/domain/entities/kyc_application_entity.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/providers/kyc_application_provider.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/active_applications_subscriptions/active_applications_subscriptions_widget.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/widgets/kyc_tab_bar.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/home_header_widget.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/subscriber_agreement_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class KycApplicationPage extends ConsumerStatefulWidget {
  const KycApplicationPage({
    super.key,
  });

  @override
  ConsumerState<KycApplicationPage> createState() => _KycApplicationPageState();
}

class _KycApplicationPageState extends ConsumerState<KycApplicationPage> {
  bool _hasInitialized = false;

  @override
  void initState() {
    super.initState();
    // Load data on first mount
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_hasInitialized) {
        _loadData();
        _hasInitialized = true;
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Only reload if already initialized (returning from another page)
    if (_hasInitialized) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _loadData();
      });
    }
  }

  void _loadData() {
    final kycApplicationNotifier =
        ref.read(kycApplicationViewmodelProvider.notifier);

    print('Loading KYC data...');
    kycApplicationNotifier.verifyESign();
  }

  @override
  Widget build(BuildContext context) {
    final kycApplication = ref.watch(kycApplicationViewmodelProvider);

    return Scaffold(
      backgroundColor: AppColors.brandPrimary100,
      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeaderWidget(),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: GestureDetector(
                  onTap: () => ref.read(navigaitonProvider).go('/home'),
                  child: SvgPicture.asset(AppIcons.leftArrowIcon, width: 20),
                ),
              ),
              const SizedBox(width: 16),
              _buildPageTitle(kycApplication.selectedTabIndex == 0),
              const KycTabBar(),
              if (kycApplication.selectedTabIndex == 0)
                ActiveApplicationsSubscriptionsWidget(),
              if (kycApplication.selectedTabIndex == 1)
                if (kycApplication.applications != null &&
                    kycApplication.applications!.isNotEmpty)
                  ...kycApplication.applications!.map((application) =>
                      _buildContent(
                          context, application, kycApplication.isPasswordSet))
                else if (kycApplication.isLoading)
                  const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                  )
                else
                  const Center(child: Text("No application data.")),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPageTitle(bool isForActice) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(
        top: 18,
        bottom: 24,
        left: 16,
      ),
      child: H1Medium(
        text: isForActice ? 'Applications' : 'KYC Applications',
        color: AppColors.brandNeutral900,
      ),
    );
  }

  Widget _buildContent(BuildContext context, KycApplicationEntity application,
      bool isPasswordSet) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: KycApplicationCard(
                application: application,
                passwordSet: isPasswordSet,
                onTap: () {
                  openCustomBottomSheet(
                    context: context,
                    child: KycApplicationCardBottomsheet(
                      application: application,
                      passwordSet: isPasswordSet,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            const FooterWidget(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
