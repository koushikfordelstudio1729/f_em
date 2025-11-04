import 'package:em_signer_flutter/commons/constants/youtube_videos_constant.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/drafts_envelopes_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/need_your_signature_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/data_widgets/approval_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/data_widgets/draft_document_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/data_widgets/e_sign_card.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/data_widgets/empty_signing_document_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/data_widgets/horizontal_scroll_container.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/data_widgets/know_more_widget_v2.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/data_widgets/signing_document_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/data_widgets/user_subscription_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class DataHomeWidget extends ConsumerWidget {
  const DataHomeWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homePageProvider);
    final currentUser = ref.watch(authProvider).user;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            if (ref.watch(authProvider).user!.profileDetailsEntity!.planName !=
                    'Free trial' &&
                ref.watch(authProvider).user!.profileDetailsEntity!.planName !=
                    'Basic' &&
                compareDates(ref
                        .watch(authProvider)
                        .user!
                        .profileDetailsEntity!
                        .expiresOn!) <=
                    14)
              const UserSubscriptionWidget(),
            if (ref.watch(authProvider).user!.profileDetailsEntity!.planName ==
                    'Free trial' ||
                ref.watch(authProvider).user!.profileDetailsEntity!.planName ==
                    'Basic')
              const UserSubscriptionWidget(),
            state.envelopesToSign.isNotEmpty
                ? HorizontalScrollContainer(
                    heading:
                        AppLocalizations.of(context)?.need_your_signature ??
                            'Need your signature',
                    dataList: state.envelopesToSign,
                    onSeeAllPressed: () {
                      // print('On Tap is getting called');
                      ref.watch(statusProvider.notifier).state =
                          "Need your signature";
                      ref.invalidate(needYourSignatureListProvider);
                      ref.invalidate(isBulkSignEnabled);
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const NeedYourSignatureWidget()));
                    },
                    widgetHeight: 332.0,
                    itemBuilder: (envelopesToSign) => SigningDocumentWidget(
                      envelopesToSign: envelopesToSign,
                    ),
                    badgeCount: state.needYourSignatureCount,
                  )
                : const EmptySigningDocumentWidget(),

            // const SizedBox(height: 20),
            if (state.drafts.isNotEmpty)
              HorizontalScrollContainer(
                heading: AppLocalizations.of(context)?.drafts ?? 'Drafts',
                dataList: state.drafts,
                onSeeAllPressed: () {
                  ref.watch(statusProvider.notifier).state = "Drafts";
                  ref.invalidate(draftsListProvider);

                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const DraftsEnvelopesWidget()));
                },
                widgetHeight: 120.0,
                itemBuilder: (draft) => DraftDocumentWidget(draft: draft),
                badgeCount: state.draftsSummaryCount,
              ),
            // @Todo: Implement State and Logic for eSign Card
            const ESignCard(),
            if (state.waitingforOthersSummaryCount > 0) const ApprovalWidget(),
            HorizontalScrollContainer(
              heading: AppLocalizations.of(context)?.know_more_about_emSigner ??
                  'Know more about emSigner',
              dataList: state.youTubeVidoesList,
              onSeeAllPressed: () {},
              showBadge: false,
              widgetHeight: 280.0,
              itemBuilder: (video) => KnowMoreWidgetV2(video: video),
              showSeeAllCta: false,
            ),
            const SizedBox(
              height: 120.0,
            )
          ],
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
}
