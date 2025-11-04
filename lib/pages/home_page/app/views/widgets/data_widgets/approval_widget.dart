import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/waiting_for_others_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ApprovalWidget extends ConsumerWidget {
  const ApprovalWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homePageProvider);

    return Padding(
      padding: const EdgeInsets.only(
          top: 12.0, bottom: 12.0, left: 16.0, right: 16.0),
      child: GestureDetector(
        onTap: () {
          // context.pushNamed('WaitingforOthersWidget');
          ref.invalidate(waitingforOthersListProvider);
          ref.watch(statusProvider.notifier).state = "Waiting for others";
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const WaitingForOthersWidget()));
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF8F1FF),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE0D1FF)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1FAE69CA),
                spreadRadius: 0,
                blurRadius: 12,
                offset: Offset(0, 4), // changes position of shadow
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgPicture.asset(
                AppIcons.newWaitingForOthersIcon,
                width: 15,
                height: 26,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    B1Medium(
                      text: AppLocalizations.of(context)?.waiting_for_others ??
                          'Waiting for others ',
                      color: AppColors.brandNeutral900,
                    ),
                    const SizedBox(height: 4),
                    B4Medium(
                      text:
                          '${state.waitingforOthersSummaryCount} ${AppLocalizations.of(context)?.new_documents ?? "new envelopes"}',
                      color: AppColors.brandNeutral600,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              SvgPicture.asset(
                AppIcons.rightArrowIcon,
                width: 24,
                height: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
