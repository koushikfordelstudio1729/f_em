import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/helper_widget_provider.dart';

// -----------------------------------------------------------------------------
//  InstructionWidget
// -----------------------------------------------------------------------------
// This version retains the scrollable timeline with dynamic connectors **and**
// ensures a 32‑pixel gap *before* the "Set Signers" and "Send for Signatures"
// steps *while* keeping the vertical line continuous through that gap.
// -----------------------------------------------------------------------------
class InstructionWidget extends StatelessWidget {
  const InstructionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      thumbVisibility: true,
      interactive: true,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Image.asset(AppImages.openEmail, width: 33, height: 33),
            const SizedBox(height: 8),
            H2Medium(
              text: AppLocalizations.of(context)?.creating_an_envelope ??
                  'Creating an Envelope',
            ),
            const SizedBox(height: 16),

            // Timeline + Content
            _TimelineBody(),
          ],
        ),
      ),
    );
  }
}

class _TimelineBody extends StatelessWidget {
  static const _gap = 32.0;

  @override
  Widget build(BuildContext context) {
    final steps = [
      (
        title:
            AppLocalizations.of(context)?.upload_document ?? 'Upload document',
        description: AppLocalizations.of(context)
                ?.begin_by_uploading_the_documents_you_need_to_have_signed ??
            'Begin by uploading the document(s) you need to have signed. You can include one or multiple files within a single envelope.',
        trailing: null,
        helpUrl: null,
      ),
      (
        title: AppLocalizations.of(context)?.set_signers ?? 'Set Signers',
        description: AppLocalizations.of(context)
                ?.once_your_documents_are_uploaded ??
            'Once your documents are uploaded, specify who needs to sign them. For each signer, indicate where their signature should be placed on the document(s).',
        trailing: _PaidFeatureCard(),
        helpUrl: null,
      ),
      (
        title: AppLocalizations.of(context)?.send_for_signatures ??
            'Send for Signatures',
        description: AppLocalizations.of(context)
                ?.if_you_are_also_a_signer_add_your_digital_signature_first_then_send_the_envelope_to_the_other_participants_for_their_signatures ??
            'If you are also a signer, add your digital signature first. Then, send the envelope to the other participants for their signatures.',
        trailing: null,
        helpUrl: 'https://support.emsigner.com/',
      ),
    ];

    return Column(
      children: List.generate(steps.length, (i) {
        final step = steps[i];
        return _TimelineStep(
          index: i + 1,
          isLast: i == steps.length - 1,
          gapAfter: i < steps.length - 1, // 32‑px after every step except last
          gapHeight: _gap,
          title: step.title,
          description: step.description,
          trailing: step.trailing,
          helpCenterUrl: step.helpUrl,
        );
      }),
    );
  }
}

class _TimelineStep extends StatelessWidget {
  final int index;
  final bool isLast;
  final bool gapAfter;
  final double gapHeight;
  final String title;
  final String description;
  final Widget? trailing;
  final String? helpCenterUrl;

  const _TimelineStep({
    required this.index,
    required this.isLast,
    required this.gapAfter,
    required this.gapHeight,
    required this.title,
    required this.description,
    this.trailing,
    this.helpCenterUrl,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline indicator + connector
          Column(
            children: [
              _buildTimelinePointer(index.toString()),
              if (!isLast)
                Expanded(
                  child: Container(width: 2, color: const Color(0xFF1C64F2)),
                ),
              if (gapAfter)
                Container(
                  width: 2,
                  height: gapHeight,
                  color: const Color(0xFF1C64F2),
                ),
            ],
          ),
          const SizedBox(width: 12),
          // Text column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                B2Bold(text: title),
                const SizedBox(height: 8),
                B4Medium(text: description, color: AppColors.brandNeutral600),
                if (helpCenterUrl != null) ...[
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () async {
                      final uri = Uri.parse(helpCenterUrl!);
                      if (await canLaunchUrl(uri)) {
                        await launchUrl(uri,
                            mode: LaunchMode.externalApplication);
                      }
                    },
                    child: B4Medium(
                      text: 'Go to Help Center',
                      color: Colors.blue,
                    ),
                  ),
                ],
                if (trailing != null) ...[
                  const SizedBox(height: 12),
                  trailing!,
                ],
                if (gapAfter) SizedBox(height: gapHeight),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelinePointer(String number) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: const Color(0xFF1C64F2),
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFCBDBFF), width: 4),
      ),
      child: Center(
        child: Text(
          number,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _PaidFeatureCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: ShapeDecoration(
        color: AppColors.brandSecondary50,
        shape: AppBorders.dashedBorder(
          dashWidth: 8.0,
          dashSpace: 6.0,
          strokeWidth: 1.0,
          color: AppColors.brandSecondary300,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(
                  AppIcons.sparkle,
                  colorFilter: const ColorFilter.mode(
                    AppColors.brandSecondary500,
                    BlendMode.srcIn,
                  ),
                  width: 16,
                  height: 16,
                ),
                const SizedBox(height: 4),
                B3Bold(
                  text: AppLocalizations.of(context)?.paid_plan_feature ??
                      'Paid Plan Feature',
                ),
                const SizedBox(height: 4),
                B4Medium(
                  text: AppLocalizations.of(context)
                          ?.create_reusable_signature_workflows_to_streamline_future_signing_processes ??
                      'Create reusable signature workflows (templates) to streamline future signing processes.',
                  color: AppColors.brandNeutral600,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
//  HelperWidget (unchanged – context only)
// -----------------------------------------------------------------------------
class HelperWidget extends ConsumerWidget {
  final String heading;
  final String description;
  final String buttonText;
  final String buttonIcon;
  final String svgBelowContainer;

  const HelperWidget({
    required this.heading,
    required this.description,
    required this.buttonText,
    required this.buttonIcon,
    required this.svgBelowContainer,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isVisible = ref.watch(helperWidgetProvider);

    if (!isVisible) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        Container(
          width: 340,
          padding: const EdgeInsets.fromLTRB(16, 16, 24, 16),
          decoration: ShapeDecoration(
            color: const Color(0xFFFFF8F1),
            shape: AppBorders.dashedBorder(
              dashWidth: 8.0,
              dashSpace: 6.0,
              strokeWidth: 1.0,
              color: AppColors.brandSecondary500,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  H4Medium(text: heading),
                  const SizedBox(height: 4),
                  B4Medium(text: description),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      ref
                          .read(helperWidgetProvider.notifier)
                          .hideHelperWidget();

                      final sheetHeight =
                          MediaQuery.of(context).size.height * 0.8;

                      openCustomBottomSheet(
                        context: context,
                        isFlexible: false,
                        child: SizedBox(
                          height: sheetHeight,
                          child: const InstructionWidget(),
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        B4Bold(
                          text: buttonText,
                          color: AppColors.brandSecondary500,
                        ),
                        const SizedBox(width: 4),
                        SvgPicture.asset(
                          buttonIcon,
                          width: 10,
                          height: 10,
                          colorFilter: const ColorFilter.mode(
                            AppColors.brandSecondary500,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Align(
          alignment: const Alignment(-0.1, 0),
          child: SvgPicture.asset(
            svgBelowContainer,
            height: 58,
          ),
        ),
      ],
    );
  }
}
