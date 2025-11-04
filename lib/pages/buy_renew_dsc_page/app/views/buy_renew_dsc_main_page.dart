import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/providers/buy_renew_dsc_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BuyRenewDscMainPage extends ConsumerStatefulWidget {
  const BuyRenewDscMainPage({super.key});

  @override
  BuyRenewDscMainPageState createState() => BuyRenewDscMainPageState();
}

class BuyRenewDscMainPageState extends ConsumerState<BuyRenewDscMainPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(buyRenewDscProvider);
    final currentPage = state.pages[state.currentStep - 1];

    return PopScope(
      canPop: state.currentStep == 1,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        final currentStep = ref.read(buyRenewDscProvider).currentStep;

        if (currentStep > 1) {
          // Defer state modification to avoid modifying during build cycle
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ref.read(buyRenewDscProvider.notifier).handleBack();
          });
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Stack(
            children: [
              // Main content - just the current page widget
              currentPage.widget,

              // Loading overlay
              if (state.isLoading) const BackdropLoader(),
            ],
          ),
        ),
      ),
    );
  }
}
