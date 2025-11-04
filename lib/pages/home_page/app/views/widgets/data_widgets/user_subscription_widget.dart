import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/user_ubscription_provider.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/app/provider/subscription_plan_and_price_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';

class UserSubscriptionWidget extends ConsumerWidget {
  const UserSubscriptionWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(userSubscriptionProvider);
    final authState = ref.watch(authProvider);

    // Define heading, background color, and illustration based on subscription state
    String headingText;
    Color backgroundColor;
    String illustrationAsset;

    if (authState.user!.profileDetailsEntity!.planName != 'Free trial' &&
        compareDates(authState.user!.profileDetailsEntity!.expiresOn!) < 15 &&
        compareDates(authState.user!.profileDetailsEntity!.expiresOn!) > 0) {
      headingText =
          '${AppLocalizations.of(context)?.your_trial_ends_in ?? 'Your plan ends in'} ${compareDates(authState.user!.profileDetailsEntity!.expiresOn!)} days';
      backgroundColor = const Color(0xFFE7F9F2);
      illustrationAsset = AppIcons.subscription;
    } else if (authState.user!.profileDetailsEntity!.planName != 'Free trail' &&
        compareDates(authState.user!.profileDetailsEntity!.expiresOn!) < 0) {
      headingText =
          'Your emSigner ${authState.user!.profileDetailsEntity!.planName} plan has ended on ${formatDate(authState.user!.profileDetailsEntity!.expiresOn ?? '')} Click on renew to renew your plan';
      backgroundColor = const Color(0xFFE7F9F2);
      illustrationAsset = AppIcons.subscription;
    } else if (authState.user!.profileDetailsEntity!.planName == 'Free trial') {
      headingText =
          '${AppLocalizations.of(context)?.your_trial_ends_in ?? "Your trial ends in"} ${compareDates(authState.user!.profileDetailsEntity!.expiresOn!)} ${AppLocalizations.of(context)?.days ?? "days"}';
      backgroundColor = AppColors.brandSecondary100;
      // Light green background for active plan
      illustrationAsset = AppIcons.noActivePlan;
    } else {
      headingText = '';
      backgroundColor = Colors.transparent;
      illustrationAsset = '';
    }

    return Padding(
      padding: const EdgeInsets.only(
          top: 16.0, bottom: 12.0, left: 16.0, right: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    B3Medium(
                      text: headingText,
                      color: AppColors.brandNeutral900,
                    ),
                    if (illustrationAsset.isNotEmpty) const SizedBox(height: 5),
                    if (authState.user!.profileDetailsEntity!.planName ==
                        'Free trial')
                      B4Medium(
                        text: AppLocalizations.of(context)
                                ?.choose_a_plan_to_enjoy_our_services_without_any_interruption ??
                            'Choose a plan to enjoy our services without any interruption.',
                        color: AppColors.brandNeutral600,
                      ),
                    if (authState.user!.profileDetailsEntity!.planName !=
                        'Free trial')
                      B4Medium(
                        text: AppLocalizations.of(context)
                                ?.choose_a_plan_to_enjoy_our_services_without_any_interruption ??
                            'Choose a plan to enjoy our services without any interruption.',
                        color: AppColors.brandNeutral600,
                      ),
                    if (illustrationAsset.isNotEmpty)
                      const SizedBox(height: 11),
                    if (illustrationAsset.isNotEmpty)
                      SizedBox(
                        height: 30.0,
                        child: ElevatedButton(
                          onPressed: () {
                            ref.invalidate(subscriptionPlanAndPriceProvider);
                            viewModel.onUpgradePressed(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.brandSecondary500,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          child: B4Bold(
                            text: authState
                                        .user!.profileDetailsEntity!.planName !=
                                    'Free trial'
                                ? AppLocalizations.of(context)?.renew ?? 'Renew'
                                : AppLocalizations.of(context)?.upgrade_now ??
                                    'Upgrade',
                            color: AppColors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (illustrationAsset.isNotEmpty)
                SizedBox(
                  width: 80,
                  height: 80,
                  child: SvgPicture.asset(illustrationAsset),
                ),
            ],
          ),
        ),
      ),
    );
  }

  int compareDates(String expiredDate) {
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

  String formatDate(String inputDate) {
    try {
      // Parse the input date-time string
      DateTime dateTime = DateFormat('M/d/yyyy h:mm:ss a').parse(inputDate);

      // Format options (uncomment/modify as needed):

      // 1. Full datetime: Monday, February 26, 2024 at 2:20 PM
      return DateFormat('EEEE, MMMM d, yyyy').format(dateTime);

      // 2. Date with 24-hour time
      // return DateFormat('EEEE, MMMM d, yyyy HH:mm').format(dateTime);

      // 3. Compact datetime
      // return DateFormat('MM/dd/yyyy h:mm a').format(dateTime);
    } catch (e) {
      // Handle potential parsing errors
      print('Error formatting date-time: $e');
      return inputDate; // Return original input if parsing fails
    }
  }
}
