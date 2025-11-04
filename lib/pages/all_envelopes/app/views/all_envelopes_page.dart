import 'package:em_signer_flutter/commons/components/connectivity/connectivity_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_count_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/main_view/main_envelope_body_one_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/main_view/main_envelope_header_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/main_view/main_other_types_envelopes.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/bottom_nav_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';

import '../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../home_page/app/views/widgets/bottom_nav_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AllEnvelopesPage extends ConsumerStatefulWidget {
  const AllEnvelopesPage({
    super.key,
  });

  @override
  ConsumerState<AllEnvelopesPage> createState() => _AllEnvelopePageState();
}

class _AllEnvelopePageState extends ConsumerState<AllEnvelopesPage> {
  final GlobalKey _envelopeActionsButtonKey = GlobalKey();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final envelopePageState = ref.watch(envelopePageProvider);
    final bottomNavViewModel = ref.read(bottomNavProvider.notifier);

    // Watch connectivity state
    final isConnected = ref.watch(connectivityNotifierProvider);

    // Respond to connectivity changes
    if (!isConnected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(notificationServiceProvider).showOfflineMessage(
          context,
          onRetry: () {
            print('Retrying connection...');
          },
        );
      });
    }

    if (envelopePageState.isLoading) {
      return const Scaffold(
        body: Center(
          child: BackdropLoader(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.brandPrimary100,
      body: SafeArea(
        bottom: false,
        child: Stack(
          // Changed from Column to Stack
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const EnvelopeHeaderWidget(),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: _handleRefresh,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16.0),
                        topRight: Radius.circular(16.0),
                      ),
                      child: SingleChildScrollView(
                        physics:
                            const AlwaysScrollableScrollPhysics(), // Add this
                        child: Container(
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16.0),
                              topRight: Radius.circular(16.0),
                            ),
                            color: AppColors.white,
                          ),
                          padding: const EdgeInsetsDirectional.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              B4Medium(
                                text: AppLocalizations.of(context)
                                        ?.active_envelopes ??
                                    'Active Envelopes',
                                color: AppColors.brandNeutral500,
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              const EnvelopeBodyOneWidget(),
                              const SizedBox(
                                height: 24,
                              ),
                              B4Medium(
                                text: AppLocalizations.of(context)?.other ??
                                    'Other',
                                color: AppColors.brandNeutral400,
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              const OtherTypesEnvelopes(),
                              // Add bottom padding for bottom navigation
                              const SizedBox(
                                  height: 80), // Adjust height as needed
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: BottomNavWidget(
                isHomeSelected: bottomNavViewModel.isHomeSelected,
                isEnvelopesSelected: bottomNavViewModel.isEnvelopesSelected,
                buttonKey: _envelopeActionsButtonKey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleRefresh() async {
    final selectedYearState = ref.watch(mainheaderUpdateProvider);
    // Add null check
    if (selectedYearState != null) {
      ref.read(mainheaderUpdateProvider.notifier).state = selectedYearState;
      await ref
          .read(envelopePageProvider.notifier)
          .getSummaryNeedYourSignatureCount(selectedYearState);
    }
  }
}
