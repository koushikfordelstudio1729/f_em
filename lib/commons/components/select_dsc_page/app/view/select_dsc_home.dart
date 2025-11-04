import 'package:em_signer_flutter/commons/components/custom_drawer/custom_drawer.dart';
import 'package:em_signer_flutter/commons/components/select_dsc_page/app/view/widgets/dsc_card.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/bottom_nav_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/home_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SelectDscHomePage extends ConsumerWidget {
  const SelectDscHomePage({super.key});

  static final GlobalKey _envelopeActionsButtonKey = GlobalKey();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.brandPrimary100,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            // White main section with rounded top corners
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 16),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: H1Medium(text: "Select DSC type"),
                          ),
                          const SizedBox(height: 16),
                          Expanded(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.only(bottom: 100),
                              child: Column(
                                children: [
                                  DscCard(
                                    title: 'DSC for Individuals',
                                    description:
                                        'Your personal digital signature for e-filing, contracts, and GST compliance.',
                                    onPressed: () {
                                      context.push(
                                        '/buy-dsc-request',
                                        extra: BuyerKind.individual,
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 20),
                                  DscCard(
                                    title: 'DSC for Organizations',
                                    description:
                                        'Issue DSCs to your company\'s signatories for filings, approvals, and tenders.',
                                    onPressed: () {
                                      context.push(
                                        '/buy-dsc-request',
                                        // '/partner-portal-page',
                                        extra: BuyerKind.organisation,
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 32),
                                ],
                              ),
                            ),
                          ),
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
