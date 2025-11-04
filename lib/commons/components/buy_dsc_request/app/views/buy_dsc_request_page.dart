import 'package:em_signer_flutter/commons/components/buy_dsc_request/app/providers/buy_dsc_request_provider.dart';
import 'package:em_signer_flutter/commons/components/buy_dsc_request/app/views/bulk_dsc_request_page/widgets/bulk_request_note.dart';
import 'package:em_signer_flutter/commons/components/buy_dsc_request/app/views/bulk_dsc_request_page/widgets/buy_button.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'bulk_dsc_request_page/widgets/form_card.dart';

class BuyDscRequestPage extends ConsumerWidget {
  const BuyDscRequestPage({super.key, required this.buyer});
  final BuyerKind buyer;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: null,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context, ref),
              const SizedBox(height: 24),
              const BuyDscFormCard(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const BulkRequestNote(),
            const SizedBox(height: 16.0),
            BuyDscRequestButton(buyer: buyer),
            const SizedBox(height: 24.0),
            const FooterWidget(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, WidgetRef ref) {
    final viewmodel = ref.read(buyDscRequestViewmodelProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: SvgPicture.asset(
            AppIcons.leftArrowIcon,
            width: 24.0,
            height: 24.0,
            colorFilter: const ColorFilter.mode(
              AppColors.brandNeutral900,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            H1Medium(text: "Buy DSC"),
            TextButton(
              onPressed: viewmodel.handlePriceListPressed,
              child: B3Medium(
                text: "DSC price list",
                color: AppColors.brandPrimary600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4.0),
        B3Medium(
          text:
              "Used for GST, MCA, Income Tax, Tender submissions, EPFO filings & more",
          color: AppColors.brandNeutral600,
        ),
      ],
    );
  }
}
