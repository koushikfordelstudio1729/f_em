import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/connectivity/connectivity_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/app/provider/subscription_plan_and_price_provider.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/app/view/tax_calculation_screen.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/app/view/widgets/subscription_plan_and_price_data.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/app/view/widgets/subscription_plan_price_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';

class SubscriptionPlanAndPricePage extends ConsumerStatefulWidget {
  final String requestType;
  const SubscriptionPlanAndPricePage({super.key, required this.requestType});

  @override
  _SubscriptionPlanAndPricePageState createState() =>
      _SubscriptionPlanAndPricePageState();
}

class _SubscriptionPlanAndPricePageState
    extends ConsumerState<SubscriptionPlanAndPricePage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // Watch connectivity state
    final isConnected = ref.watch(connectivityNotifierProvider);
    final state = ref.watch(subscriptionPlanAndPriceProvider);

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

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: state.isLoading
              ? const Center(child: BackdropLoader())
              : Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SubscriptionPlanPriceHeader(),
                    const Expanded(
                        child: SingleChildScrollView(
                      child: SubscriptionPlanAndPriceDataWidget(),
                    )),
                    if (!state.isLoading)
                      _buildButton(state.currentSelectedPlanName, context)
                  ],
                )),
    );
  }

  Widget _buildButton(String planAndPriceName, BuildContext context) {
    final state = ref.watch(subscriptionPlanAndPriceProvider);
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 8, 15, 8),
      width: double.infinity,
      child: SolidButtonWidget(
          label: 'Subscribe to $planAndPriceName',
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => TaxCalculationScreen(
                    requestType: widget.requestType,
                    selectedPlan: state.planName,
                    price: state.price),
              ),
            );
          }),
    );
  }
}
