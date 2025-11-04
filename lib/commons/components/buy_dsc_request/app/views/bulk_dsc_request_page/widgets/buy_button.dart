import 'package:em_signer_flutter/commons/components/buy_dsc_request/app/providers/buy_dsc_request_provider.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class BuyDscRequestButton extends ConsumerWidget {
  const BuyDscRequestButton({
    super.key,
    required this.buyer,
  });

  final BuyerKind buyer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(buyDscRequestViewmodelProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SizedBox(
        width: double.infinity,
        child: SolidButtonWidget(
          label: 'Buy Certificate',
          onPressed: () => _goNext(context, ref, form.isOutsideIndia),
          backgroundColor: AppColors.brandPrimary600,
          disableBackgroundColor: AppColors.brandPrimary300,
          labelColor: AppColors.brandPrimary50,
          border: BorderSide.none,
        ),
      ),
    );
  }

  void _goNext(BuildContext context, WidgetRef ref, bool isOutsideIndia) {
    ref.invalidate(buyDscRequestViewmodelProvider);
    late final String next;

    switch (buyer) {
      case BuyerKind.individual:
        next = isOutsideIndia ? '/dsc-kyc-foreign-individual-page' : '/buy-renew-dsc-home';
        break;

      case BuyerKind.organisation:
        next = isOutsideIndia
            ? '/dsc-for-foreign-organisation'
            : '/dsc-for-organisation';
        break;
    }

    debugPrint('Navigating to $next');
    context.push(next);
  }
}
