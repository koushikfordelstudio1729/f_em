// lib/pages/home_page/app/views/home_page.dart

import 'dart:async';

import 'package:em_signer_flutter/commons/app/route_tracker.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/connectivity/connectivity_provider.dart';
import 'package:em_signer_flutter/commons/components/custom_drawer/custom_drawer.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/success_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/walkthrough/app/providers/walkthrough_provider.dart';
import 'package:em_signer_flutter/commons/components/walkthrough/app/views/walkthrough_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/bottom_nav_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/geo_fence_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/isfirstview_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/isfreetrial_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/bottom_nav_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/center_add_button_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/data_home_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/empty_home_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/empty_widgets/home_walkthrough_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/enable_location_services_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/home_header_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/location_ask_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/restricted_dashboard_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/account_details_providers/account_detials_page_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/account_details_viewmodels/account_details_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'widgets/switch_account_widget.dart';

// import 'widgets/switch_account_widget.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final GlobalKey _envelopeActionsButtonKey = GlobalKey();
  bool _initialized = false;
  bool _hasCheckedLocationPermission = false;
  bool _hasShownLocationServiceDisabledDialog = false;
  bool _hasShownFreeTrialBottomSheet = false;
  bool _handledRoute = false;

  @override
  void initState() {
    super.initState();
    // mark first-view complete after 2s
    Timer(const Duration(seconds: 2), () {
      if (mounted && ref.read(firstViewProvider)) {
        ref.read(firstViewProvider.notifier).setFirstViewComplete();
      }
    });
  }

  Future<void> _handleBiometricAuthentication() async {
    final isEnabled = ref.read(isBiometricEnabledProvider);
    final isAuthenticated = ref.read(isBiometricAuthenticated);

    if (isEnabled && !isAuthenticated) {
      final vm = ref.read(accountDetailsProvider.notifier);

      final success = await vm.authenticateUserWithBiometrics(context);

      if (!success) {
        // show retry dialog
        await vm.authenticateUserWithBiometrics(context);
      }

      // on success
      ref.read(isBiometricAuthenticated.notifier).state = true;
      ScaffoldMessenger.of(context).showSnackBar(
        const SuccessSnackbarWidget(
          message: 'Biometric/Face ID authentication successful.',
        ).createSnackBar(),
      );
    }

    // either not enabled or now authenticated
    navigateToDocumentViewer(ref);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final homeVM = ref.read(homePageProvider.notifier);
    if (!_initialized) {
      _initialized = true;
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (mounted && homeVM.isFirstTimeInitialization) {
          await homeVM.initialize(ref);
        }
      });
    }

    if (_handledRoute) return;
    _handledRoute = true;

    // defer biometric until after first frame
    // final cameFromLogin = previousRouteName == '/login';
    // if (!cameFromLogin) {
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     _handleBiometricAuthentication();
    //   });
    // }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleBiometricAuthentication();
    });
  }

  void _showLocationPermissionDialog() {
    openCustomBottomSheet(
      context: context,
      child: const LocationAskWidget(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isConnected = ref.watch(connectivityNotifierProvider);
    final isFirstView = ref.read(firstViewProvider);
    final homeState = ref.watch(homePageProvider);
    final bottomNav = ref.watch(bottomNavProvider);
    final authState = ref.watch(authProvider);
    final isFreeTrial = ref.watch(freeTrialProvider);

    if (isFreeTrial != null && !isFreeTrial && !_hasShownFreeTrialBottomSheet) {
      _hasShownFreeTrialBottomSheet = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(homePageProvider.notifier).openFreeTrialBottomSheet(context);
      });
    }

    final geoFence = ref.watch(geofenceStatusProvider);
    if (!_hasCheckedLocationPermission &&
        geoFence.status == GeoFenceStatus.permissionNeeded) {
      _hasCheckedLocationPermission = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showLocationPermissionDialog();
      });
    }

    if (geoFence.status == GeoFenceStatus.serviceDisabled &&
        !_hasShownLocationServiceDisabledDialog) {
      _hasShownLocationServiceDisabledDialog = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        openCustomBottomSheet(
          context: context,
          child: const EnableLocationServicesWidget(),
        );
      });
    }

    if (!isConnected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(notificationServiceProvider).showOfflineMessage(
              context,
              onRetry: () => print('Retrying…'),
            );
      });
    }

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    if (homeState.isInitializing || homeState.user == null) {
      return const Scaffold(body: BackdropLoader());
    }

    if (authState.user!.permissionId == '11') {
      return const Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Column(
            children: [
              HomeHeaderWidget(),
              Expanded(child: RestrictedDashboardWidget()),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.brandPrimary100,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            RefreshIndicator.adaptive(
              onRefresh: _handleRefresh,
              child: Column(
                children: [
                  const HomeHeaderWidget(),
                  Expanded(
                    child: (isFirstView && !homeState.hasData)
                        ? EmptyHomeWidget(homeState.youTubeVidoesList)
                        : const DataHomeWidget(),
                  ),
                ],
              ),
            ),
            if (authState.user!.permissionId != '11')
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: BottomNavWidget(
                  isHomeSelected: bottomNav.isHomeSelected,
                  isEnvelopesSelected: bottomNav.isEnvelopesSelected,
                  buttonKey: _envelopeActionsButtonKey,
                ),
              ),
            WalkthroughWidget(
              highlightedKeys: [_envelopeActionsButtonKey],
              highlightedWidgets: [
                CenterAddButtonWidget(
                  navViewModel: bottomNav,
                  disableTap: false,
                  hasWhiteBorder: true,
                )
              ],
              customWalkthroughWidgets: [
                HomeWalkthroughWidget(
                  onSkip: () {
                    ref
                        .read(walkthroughViewModelProvider.notifier)
                        .completeWalkthrough('homePage');
                  },
                  title: AppLocalizations.of(context)
                          ?.how_about_we_begin_by_creating_your_first_envelope ??
                      'How about we begin by creating your first envelope?',
                  description: AppLocalizations.of(context)
                          ?.envelope_is_where_you_can_add_your_document_specify_signers_and_send_it_out_in_minutes ??
                      'Envelope is where you can add your document, specify signers, and send it out in minutes.',
                  skipText: "I'll do it later >",
                ),
              ],
              pageKey: 'homePage',
              isAbove: const [true],
              triangleColor: const Color(0xFFFFF6F1),
              customWalkthroughWidgetWidth: 256.0,
            ),
            if (homeState.isLoading) const BackdropLoader(),
          ],
        ),
      ),
    );
  }

  Future<void> _handleRefresh() async {
    ref.invalidate(documentSigningPageProvider);
    ref.invalidate(documentPreviewPageProvider);
    ref.invalidate(docInitiationPageProvider);
    ref.invalidate(globalEnvelopeProvider);
    ref.invalidate(userSignatureProvider);
    ref.invalidate(signatureProvider);
    await ref.read(homePageProvider.notifier).reinitialize(ref);
  }

  Future<void> navigateToDocumentViewer(WidgetRef ref) async {
    final storage = CentralizedLocalStorageService();
    final wf = await storage.getData('WORKFLOWID');
    final tf = await storage.getData('TEMPLATEID');
    final cusID = await storage.getData('CURRENTSUBSCRIBERID');

    if (cusID != null &&
        cusID != '0' &&
        cusID != ref.watch(authProvider.notifier).currentUser!.subscriberId) {
      Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const SwitchAccount(),
          ));
      return;
    }
    if (wf != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        try {
          context.pushNamed(
            'DocumentSigningPage',
            pathParameters: {'workflowId': wf},
            queryParameters: {'templateId': tf},
          );
          storage.saveData('WORKFLOWID', null);
          storage.saveData('TEMPLATEID', null);
        } catch (_) {
          Navigator.of(context).pushNamed(
            '/documentSigning',
            arguments: {'workflowId': wf, 'templateId': tf},
          );
        }
      });
    }
  }
}
