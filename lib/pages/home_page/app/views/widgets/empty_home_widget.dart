import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/empty_widgets/banner_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/empty_widgets/helper_widget.dart';
import 'package:em_signer_flutter/pages/home_page/domain/entities/know_more_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../../commons/constants/youtube_videos_constant.dart';
import '../../../../../commons/utils/services/auth_notifier.dart';
import 'data_widgets/horizontal_scroll_container.dart';
import 'data_widgets/know_more_widget_v2.dart';
import 'data_widgets/user_subscription_widget.dart';

class EmptyHomeWidget extends ConsumerWidget {
  List<KnowMoreEntity> youTubeVidoesList;
  EmptyHomeWidget(this.youTubeVidoesList, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      // Ensure this Container has a background to cover the full area
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                if (ref
                        .watch(authProvider)
                        .user!
                        .profileDetailsEntity!
                        .planName ==
                    'Free trial')
                  const UserSubscriptionWidget(),
                const BannerWidget(),
                // const SizedBox(height: 16),
                HorizontalScrollContainer(
                  heading:
                      AppLocalizations.of(context)?.know_more_about_emSigner ??
                          'Know more about emSigner',
                  //dataList: YoutubeVideosConstant.videos,
                  dataList: youTubeVidoesList,
                  onSeeAllPressed: () {},
                  showBadge: false,
                  widgetHeight: 280.0,
                  itemBuilder: (video) => KnowMoreWidgetV2(video: video),
                  showSeeAllCta: false,
                ),

                // Add any other widgets you want
              ],
            ),
          ),
          Positioned(
            bottom: 111,
            left: 0,
            right: 0,
            child: HelperWidget(
              heading: AppLocalizations.of(context)
                      ?.create_your_first_envelope_by_clicking_the_plus_button ??
                  'Create your first envelope by clicking the "+" button',
              description: AppLocalizations.of(context)
                      ?.envelope_is_where_you_can_add_your_document_specify_signers_and_send_it_out_in_minutes ??
                  'Envelope is where, you can add your document, specify signers, and send it out in minutes.',
              buttonText:
                  AppLocalizations.of(context)?.learn_more_about_envelope ??
                      'Learn more about envelope',
              buttonIcon: AppIcons.rightArrowIcon,
              svgBelowContainer: AppIcons.helperArrow,
            ),
          ),
        ],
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
