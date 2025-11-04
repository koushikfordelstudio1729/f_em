import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/subscription_details_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/widgets/profile_page_header_widget.dart';

import 'package:em_signer_flutter/pages/profile_page/app/views/subscription_details_widgets/subscription_details_widgets.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/app/provider/subscription_plan_and_price_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';

class SubscriptionDetailsPage extends ConsumerWidget {
  const SubscriptionDetailsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(subscriptionDetailsProvider);
    return Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        color: AppColors.brandSecondary50,
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.59,
          child: Column(
            children: [
              const ProfilePageHeaderWidget(
                heading: 'Subscription details',
              ),
              const SizedBox(
                height: 24,
              ),
              _buildPlanDetailsWidget(
                  planName: state.getPlanName(),
                  expiresOn: state.getexipryDate(),
                  context: context,
                  ref: ref),
              const SubscriptionDetailsWidgets(),
            ],
          ),
        ));
  }

  Widget _buildPlanDetailsWidget(
      {required String planName,
      required String expiresOn,
      required BuildContext context,
      required WidgetRef ref}) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              H2Medium(
                text: planName,
                color: AppColors.brandNeutral900,
              ),
              const SizedBox(
                height: 2,
              ),
              if (ref
                  .watch(authProvider)
                  .user!
                  .profileDetailsEntity!
                  .isEnvelope!)
                B4Medium(
                  text:
                      '${ref.watch(authProvider).user!.noofEnvelopes!}  envelopes',
                  color: AppColors.brandNeutral900,
                )
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (compareDates(expiresOn) || planName == 'Basic')
                GestureDetector(
                  child: Container(
                      padding: const EdgeInsetsDirectional.all(8.0),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.brandPrimary600),
                      child: Center(
                        child: B4Bold(
                          text: (planName == 'Free trial' ||
                                  planName == 'Basic')
                              ? AppLocalizations.of(context)?.upgrade_now ??
                                  'Upgrade now'
                              : AppLocalizations.of(context)?.renew ?? 'Renew',
                          color: AppColors.brandNeutral50,
                        ),
                      )),
                  onTap: () {
                    ref.invalidate(subscriptionPlanAndPriceProvider);
                    context.pushNamed('subscriptionPlanAndPricePage',
                        pathParameters: {'RequestType': '2'});
                  },
                ),
              const SizedBox(
                height: 4,
              ),
              if (compareNoofDates(expiresOn) < 0)
                B4Medium(
                  text: 'Expired on $expiresOn',
                  color: AppColors.brandNeutral900,
                )
              else
                B4Medium(
                  text: 'Expires on $expiresOn',
                  color: AppColors.brandNeutral900,
                )
            ],
          )
        ],
      ),
    );
  }

  bool compareDates(String expiredDate) {
    String cleanedDate = expiredDate.replaceAll(RegExp(r'[^\w\s,:]'), '');

    // Try different date formats
    final List<String> formatPatterns = [
      'MMM dd,yyyy at H', // For format like "Jan 22,2026 at 8"
      'MMM dd,yyyy', // For format like "Jan 22,2026"
      'MMM dd, yyyy', // For format like "Jan 22, 2026"
      'MMM dd, yyyy at H' // For format like "Jan 22, 2026 at 8"
    ];

    DateTime? expiryDateTime;

    // Try parsing with different formats
    for (String pattern in formatPatterns) {
      try {
        final dateFormat = DateFormat(pattern);
        expiryDateTime = dateFormat.parse(cleanedDate);
        break; // Break if successful
      } catch (e) {
        continue; // Try next format if current fails
      }
    }

    // If none of the formats worked
    if (expiryDateTime == null) {
      print('Error: Could not parse date: $expiredDate');
      return false;
    }

    // Get current date
    final today = DateTime.now();

    // Calculate difference in days, ignoring time component
    final differenceInDays =
        DateTime(expiryDateTime.year, expiryDateTime.month, expiryDateTime.day)
            .difference(DateTime(today.year, today.month, today.day))
            .inDays;

    // Check if difference is less than or equal to 30 days and greater than 0
    return differenceInDays <= 30 && differenceInDays > 0;
  }

  int compareNoofDates(String expiredDate) {
    try {
      // First, try to parse the input format "MM/dd/yyyy hh:mm:ss a"
      final inputFormat = DateFormat('MM/dd/yyyy hh:mm:ss a');
      DateTime? expiryDateTime;

      try {
        expiryDateTime = inputFormat.parse(expiredDate);
      } catch (e) {
        // If the first format fails, try alternative formats
        final List<String> formatPatterns = [
          'MMM dd,yyyy at H', // Jan 22,2026 at 8
          'MMM dd,yyyy', // Jan 22,2026
          'MMM dd, yyyy', // Jan 22, 2026
          'MMM dd, yyyy at H', // Jan 22, 2026 at 8
          'MM/dd/yyyy HH:mm:ss', // 03/19/2025 10:21:05
        ];

        String cleanedDate = expiredDate.replaceAll(RegExp(r'[^\w\s,:]'), '');

        for (String pattern in formatPatterns) {
          try {
            final dateFormat = DateFormat(pattern);
            expiryDateTime = dateFormat.parse(cleanedDate);
            break;
          } catch (e) {
            continue;
          }
        }
      }

      if (expiryDateTime == null) {
        print('Error: Could not parse date: $expiredDate');
        return 0;
      }

      // Get current date
      final now = DateTime.now();

      // Calculate difference in days, ignoring time component
      final difference = DateTime(
        expiryDateTime.year,
        expiryDateTime.month,
        expiryDateTime.day,
      ).difference(DateTime(
        now.year,
        now.month,
        now.day,
      ));

      return difference.inDays;
    } catch (e) {
      print('Error while comparing dates: $e');
      return 0;
    }
  }
}
