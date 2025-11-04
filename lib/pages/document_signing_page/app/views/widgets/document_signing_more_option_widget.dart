import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/comments_page_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/other_actions_viewmodel.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/more_options_widgets/document_signing_decline_widget.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/more_options_widgets/document_signing_delegate_widget.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/more_options_widgets/document_signing_doc_log_widget.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/more_options_widgets/document_signinig_share_widget.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/more_options_widgets/widgets/document_signing_attachment_toggle_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../all_envelopes/app/providers/download_workflow_documents_provider.dart';
import '../../../../all_envelopes/app/providers/signing_order_page_provider.dart';
import '../../../../all_envelopes/app/views/widgets/common_widgets/download_workflow_documents_page.dart';
import '../../../../all_envelopes/app/views/widgets/common_widgets/signing_orders/singning_orders_home_widget.dart';

class DocumentSignedMoreOption extends ConsumerWidget {
  final bool? isSignatory;
  final bool? isDocLogs;
  final int? workFlowId;

  const DocumentSignedMoreOption({
    this.isSignatory,
    this.isDocLogs,
    this.workFlowId,
    super.key,
  });

  void _documentSigningDownload(BuildContext context, WidgetRef ref) {
    final viewModel = ref
        .read(documentSigningPageProvider.notifier)
        .downloadWorkflow(context);
  }

  void _documentComments(BuildContext context, WidgetRef ref) {
    ref.invalidate(commentsPageProvider);

    ref
        .read(documentSigningPageProvider.notifier)
        .documentComments(context, ref, workFlowId!);
  }

  void _documentSigningDecline(BuildContext context, WidgetRef ref) {
    openCustomBottomSheet(
      context: context,
      child: const DocumentSigningDeclineWidget(),
    );
  }

  void _hanleDelegateSomeone(BuildContext context, WidgetRef ref) async {
    await ref.read(documentSigningPageProvider.notifier).getUsersToDelegate();
    openCustomBottomSheet(
      context: context,
      child: const DelegateSomeoneWidget(),
    );
  }

  void _handleShare(BuildContext context, WidgetRef ref) {
    try {
      openCustomBottomSheet(
        context: context,
        child: const ShareFieldWidget(),
      );
    } catch (e) {
      print('Error opening ShareFieldWidget: $e');
    }
  }

  void _handleDocumentSigningAttachmentsInfoToggle(
      BuildContext context, WidgetRef ref, int workflowid) {
    openCustomBottomSheet(
      context: context,
      child: DocumentSigningAttachmentsToggleWidget(workflowId: workflowid),
    );
  }

  void _documentSigningDocLog(BuildContext context, WidgetRef ref) {
    ref.read(docLogselectedYearProvider.notifier).state =
        DateTime.now().year.toString();
    ref.read(docLogheaderUpdateProvider.notifier).state =
        ref.read(docLogselectedYearProvider);
    openCustomBottomSheet(
      context: context,
      child: const DocumentLogWidget(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(documentSigningPageProvider);

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              if (isSignatory == true)
                _buildOptionItem(
                  icon: AppIcons.addSignatoryIcon,
                  title: H4Medium(
                    text: AppLocalizations.of(context)?.add_signatory ??
                        'Add signatory',
                    color: AppColors.brandNeutral900,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                  },
                  ref: ref,
                ),
              const SizedBox(height: 12),
              _buildOptionItem(
                icon: AppIcons.newdeclinedIcon,
                title: H4Medium(
                  text: AppLocalizations.of(context)?.decline ?? 'Decline',
                  color: AppColors.stateRed600,
                ),
                iconColor: AppColors.stateRed600,
                onTap: () {
                  Navigator.pop(context);
                  Future.delayed(Duration(milliseconds: 200), () {
                    _documentSigningDecline(context, ref);
                  });
                },
                ref: ref,
              ),
              const SizedBox(height: 12),
              if (!ref.watch(documentSigningPageProvider).isDelegated)
                _buildOptionItem(
                  icon: AppIcons.delegateIcon,
                  title: H4Medium(
                    text: AppLocalizations.of(context)?.delegate_keyword ??
                        'Delegate',
                    color: AppColors.brandNeutral900,
                  ),
                  onTap: () {
                    // Navigator.pop(context);
                    Future.delayed(Duration(milliseconds: 200), () {
                      _hanleDelegateSomeone(context, ref);
                    });
                  },
                  ref: ref,
                ),
              const SizedBox(height: 12),
              _buildActionItem(
                context: context,
                icon: SvgPicture.asset(
                  AppIcons.downloadIcon,
                  width: 20,
                  height: 20,
                ),
                text: AppLocalizations.of(context)?.download ?? 'Download',
                onTap: () {
                  Navigator.pop(context);
                  ref.invalidate(downloadWorkflowDocumentsProvider);
                  ref.read(workflowIdProvider.notifier).state = workFlowId!;
                  ref.read(documentNameProvider.notifier).state = '';
                  // _documentSigningDownload(context, ref);
                  openCustomBottomSheet(
                      context: context,
                      child: DownloadWorkflowDocumentsPage(
                          workFlowId: workFlowId!));
                },
              ),
              const SizedBox(height: 12),
              _buildOptionItem(
                icon: AppIcons.shareIcon,
                title: H4Medium(
                  text: AppLocalizations.of(context)?.share ?? 'Share',
                  color: AppColors.brandNeutral900,
                ),
                onTap: () {
                  Navigator.pop(context);
                  Future.delayed(Duration(milliseconds: 200), () {
                    _handleShare(context, ref);
                  });
                },
                ref: ref,
              ),
              const SizedBox(height: 12),
              _buildOptionItem(
                icon: AppIcons.shareIcon,
                title: H4Medium(
                  text: 'Signing Order',
                  color: AppColors.brandNeutral900,
                ),
                onTap: () {
                  Navigator.pop(context);
                  Future.delayed(Duration(milliseconds: 200), () {
                    ref.invalidate(signingOrderPageProvider);
                    ref.read(workflowIdProvider.notifier).state = workFlowId!;
                    //  Navigator.pop(context);
                    openCustomBottomSheet(
                        context: context, child: SigningOrdersHomeWidget());
                  });
                },
                ref: ref,
              ),
              const SizedBox(height: 12),
              _buildOptionItem(
                icon: AppIcons.commentsIcon,
                title: H4Medium(
                  text: AppLocalizations.of(context)?.comments ?? 'Comments',
                  color: AppColors.brandNeutral900,
                ),
                onTap: () {
                  Navigator.pop(context);
                  Future.delayed(Duration(milliseconds: 200), () {
                    _documentComments(context, ref);
                  });
                },
                ref: ref,
              ),
              const SizedBox(height: 12),
              _buildOptionItem(
                icon: AppIcons.viewAddAttachmentIcon,
                title: H4Medium(
                  text: AppLocalizations.of(context)?.view_add_attachments ??
                      'View/add attachments',
                  color: AppColors.brandNeutral900,
                ),
                onTap: () {
                  // Navigator.pop(context);
                  //Future.delayed(Duration(milliseconds: 200), () {
                  // Read the attachments from the state
                  // final hasAttachments = ref
                  //         .read(documentSigningPageProvider)
                  //         .attachments
                  //         ?.isNotEmpty ??
                  //     false;

                  ref
                      .read(documentSigningPageProvider.notifier)
                      .handleDocumentSigningAttachmentsToggle(
                          context, ref, workFlowId!);
                  // } else {
                  //   _handleDocumentSigningAttachmentsInfoToggle(
                  //       context, ref, workFlowId!);
                  // }
                  //}
                  //);
                },
                ref: ref,
              ),
              const SizedBox(height: 12),
              if (isDocLogs != false)
                _buildOptionItem(
                  icon: AppIcons.docLogsIcon,
                  title: H4Medium(
                    text: AppLocalizations.of(context)?.doc_logs ?? 'Doc logs',
                    color: AppColors.brandNeutral900,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    Future.delayed(Duration(milliseconds: 200), () {
                      _documentSigningDocLog(context, ref);
                    });
                  },
                  ref: ref,
                ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
              ),
            ],
          ),
        ),
        if (state.isLoading)
          const Positioned.fill(
            child: BackdropLoader(),
          )
      ],
    );
  }

  Widget _buildActionItem({
    required BuildContext context,
    required SvgPicture icon,
    required String text,
    required VoidCallback? onTap,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: onTap,
          child: Row(
            children: [
              icon,
              const SizedBox(
                width: 16,
              ),
              if (text != AppLocalizations.of(context)!.delete)
                H4Medium(text: text),
              if (text == AppLocalizations.of(context)!.delete)
                Text(
                  AppLocalizations.of(context)!.delete ?? 'Delete',
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'DM Sans',
                    fontWeight: FontWeight.w500,
                    color: AppColors.stateRed600,
                  ),
                )
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOptionItem({
    required String icon,
    required Widget title,
    required VoidCallback onTap,
    required WidgetRef ref,
    Color? iconColor,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            SvgPicture.asset(
              icon,
              height: 24.0,
              width: 20.0,
              colorFilter: iconColor != null
                  ? ColorFilter.mode(iconColor, BlendMode.srcIn)
                  : ColorFilter.mode(
                      AppColors.brandNeutral900, BlendMode.srcIn),
            ),
            const SizedBox(width: 12),
            title,
          ],
        ),
      ),
    );
  }

  void _getAttachments(BuildContext context, int? workFlowId,
      OtherActionsViewmodel viewModel, WidgetRef ref) {
    viewModel.getAllAttachments(context, workFlowId!, ref, false);
  }
}
