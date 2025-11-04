import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class WorkflowTypeInfoWidget extends StatefulWidget {
  const WorkflowTypeInfoWidget({super.key});

  @override
  State<WorkflowTypeInfoWidget> createState() => _WorkflowTypeInfoWidgetState();
}

class _WorkflowTypeInfoWidgetState extends State<WorkflowTypeInfoWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          H3Medium(
            text: AppLocalizations.of(context)?.what_is_workflow_type ??
                'What is workflow type?',
            color: AppColors.brandNeutral900,
          ),
          const SizedBox(height: 32),
          _buildWorkFlowTypeInfoListItem(
            AppLocalizations.of(context)?.serial_workflow ?? 'Serial workflow',
            AppLocalizations.of(context)?.in__serial_workflow_the_document_is_signed_in_specific_order_each_recipient_must_sign_the_document_before_it_is_passed_on_to_the_next_recipient ??
                'In a Serial Workflow, the document is signed in a specific order. Each recipient must sign the document before it is passed on to the next recipient.',
            AppIcons.serialWorkflowIcon,
          ),
          const SizedBox(height: 24),
          _buildWorkFlowTypeInfoListItem(
            AppLocalizations.of(context)?.parallel_workflow ??
                'Parallel workflow',
            AppLocalizations.of(context)?.in_parallel_workflow_the_document_is_sent_to_all_participants_simultaneously_each_recipient_can_sign_the_document_independently_of_others ??
                'In a Parallel Workflow, the document is sent to all participants simultaneously. Each recipient can sign the document independently of others.',
            AppIcons.parallelWorkflowIcon,
          ),
        ],
      ),
    );
  }

  Row _buildWorkFlowTypeInfoListItem(
      String heading, String body, String iconPath) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32, // Width of the container
          height: 32, // Height of the container
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.accentPurple100, // Background color
            borderRadius: BorderRadius.circular(8), // Rounded corners
          ),
          child: SvgPicture.asset(
            iconPath,
            width: 19.2,
            height: 19.2,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          fit: FlexFit.loose,
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: 310,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                H4Medium(
                  text: heading,
                  color: AppColors.brandNeutral900,
                ),
                const SizedBox(height: 4),
                B4Regular(
                  text: body,
                  color: AppColors.brandNeutral600,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
