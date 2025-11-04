import 'package:em_signer_flutter/commons/components/custom_drawer/custom_drawer.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/referral_card/referral_card.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/bottom_nav_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/home_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ReferDscHomePage extends ConsumerWidget {
  const ReferDscHomePage({super.key});

  static final GlobalKey _envelopeActionsButtonKey = GlobalKey();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.brandPrimary100,
      drawer: const CustomDrawer(selectedSection: DrawerSection.referDSC),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            // Main layout
            Positioned.fill(
              child: Column(
                children: [
                  const HomeHeaderWidget(),
                  Expanded(
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.0),
                          topRight: Radius.circular(16.0),
                        ),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: SingleChildScrollView(
                              padding:
                                  const EdgeInsets.fromLTRB(16, 20, 16, 100),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  H1Medium(
                                    text: 'Choose DSC referral type',
                                    color: AppColors.brandNeutral900,
                                  ),
                                  const SizedBox(height: 16),
                                  ReferCard(
                                    title: 'Authorized signatory',
                                    description:
                                        'For signing on behalf of a company in official filings, government portals (GST, MCA), and tenders.',
                                    onRefer: () {
                                      context.push(
                                          '/authorized-signatory-enrolment');
                                    },
                                  ),
                                  const SizedBox(height: 24),
                                  ReferCard(
                                    title: 'Applicant',
                                    description:
                                        'For individuals applying for services like Income Tax filing, EPFO submissions, and other statutory needs.',
                                    onRefer: () {
                                      context.push('/applicant-enrolment-page');
                                    },
                                  ),
                                  const SizedBox(height: 24),
                                  ReferCard(
                                    title: 'Organization applicant',
                                    description:
                                        'For organizations needing a DSC for regulatory compliance, internal approvals, or large–scale digital signing.',
                                    onRefer: () {
                                      context
                                          .push('/organization-applicant-page');
                                    },
                                  ),
                                  const SizedBox(height: 32),
                                ],
                              ),
                            ),
                          ),
                          const FooterWidget(),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Floating bottom nav bar
            // @Todo: The Home Icon not work
            Positioned(
              bottom: 0,
              left: 16,
              right: 16,
              child: BottomNavWidget(
                isHomeSelected: false,
                isEnvelopesSelected: false,
                buttonKey: _envelopeActionsButtonKey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
