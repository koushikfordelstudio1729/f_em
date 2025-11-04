import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/environment/global_environment.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/comments_page_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/download_workflow_documents_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/other_actions_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/signing_order_page_provider.dart';

import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/other_actions_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/comments/comments_home_page.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/download_workflow_documents_page.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/individual_document_log_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/share_common_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/signing_orders/signing_orders_page.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/signing_orders/singning_orders_home_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/custom_status_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/attachment_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/empty_widgets/instruction_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/components/button/app/views/outline_button_widget.dart';
import '../../../../../../commons/components/button/app/views/solid_button_widget.dart';
import '../../../../../../commons/components/connectivity/connectivity_provider.dart';
import '../../../../../../commons/components/document_uploader/app/views/selected_documents_list.dart';
import '../../../../../../commons/components/envelope/app/providers/envelope_provider.dart';
import '../../../../../../commons/components/snackbar/app/views/success_snackbar_widget.dart';
import '../../../../../../commons/presenters/providers/notification_service_provider.dart';
import '../../../../../doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import '../../../../../document_signing_page/app/views/widgets/more_options_widgets/document_signing_doc_log_widget.dart';
import '../../../../../template_page/app/views/template_page.dart';
import 'common_bottom_widget_sheet.dart';
import 'envelope_details_bottom_widget_sheet.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

///
/// Please Fix the file name to document_action_sheet.dart
///
class DocumentActionSheet extends ConsumerWidget {
  final String documentName;
  final int workFlowId;
  final bool isRecallNeeded;
  final bool isMarkAsInactive;
  final bool isSendRemainder;
  final bool isLinkenvelope;
  final bool isCertificate;
  final bool isvalidationReport;
  final bool isComment;
  final bool isDownload;
  final bool isShare;
  final bool isRemarks;
  final bool isDelete;
  final int documentId;
  final EnvelopeDataEntity? entity;
  final bool isSigningOrder;
  final String status;
  final bool isInside;
  final bool isInitiate;
  final String? fileData;
  final bool isDecline;
  final bool? isCustomStatus;
  final int? attachmentId;
  final IndividualAttachmentEntity? attachmentEntity;
  final bool? isAttachment;
  final bool? isDocumentLog;
  final bool? isAttachmentDownload;

  const DocumentActionSheet({
    super.key,
    required this.isInside,
    required this.documentName,
    required this.workFlowId,
    required this.isRecallNeeded,
    required this.isMarkAsInactive,
    required this.isSendRemainder,
    required this.isLinkenvelope,
    required this.isCertificate,
    required this.isvalidationReport,
    required this.isComment,
    required this.isInitiate,
    required this.isDownload,
    this.isCustomStatus,
    required this.isShare,
    required this.documentId,
    required this.isRemarks,
    required this.isDelete,
    required this.isSigningOrder,
    required this.entity,
    required this.status,
    required this.fileData,
    required this.isDecline,
    this.attachmentId,
    this.attachmentEntity,
    this.isAttachment,
    this.isDocumentLog = false,
    this.isAttachmentDownload = false,
  });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(otherActionsPageProvider.notifier);
    final state = ref.watch(otherActionsPageProvider);
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    final globalviewModel = ref.watch(docInitiationPageProvider.notifier);

    if (state.isLoading) {
      return const Center(child: BackdropLoader());
    }

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isDecline)
            _buildActionItem(
                context: context,
                icon: SvgPicture.asset(AppIcons.declinedIcon),
                text: AppLocalizations.of(context)?.decline ?? 'Decline',
                onTap: () {
                  final isConnected = ref.watch(connectivityNotifierProvider);

                  // Respond to connectivity changes
                  if (!isConnected) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      ref.read(notificationServiceProvider).showOfflineMessage(
                        context,
                        onRetry: () {
                          print('Retrying connection...');
                        },
                      );
                    });
                  } else {
                    _declineEnvelope(context, workFlowId, viewModel, ref);
                  }
                }),
          if (!isInside)
            _buildActionItem(
              context: context,
              icon: SvgPicture.asset(
                AppIcons.infoIcon,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                    AppColors.brandPrimary600, BlendMode.srcIn),
              ),
              text: AppLocalizations.of(context)?.envelope_details ??
                  'Envelope details',
              onTap: () {
                if (status != AppLocalizations.of(context)?.drafts &&
                    status != AppLocalizations.of(context)?.initiate) {
                  final isConnected = ref.watch(connectivityNotifierProvider);

                  // Respond to connectivity changes
                  if (!isConnected) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      ref.read(notificationServiceProvider).showOfflineMessage(
                        context,
                        onRetry: () {
                          print('Retrying connection...');
                        },
                      );
                    });
                  } else {
                    _envelopeDetails(
                        viewModel, context, workFlowId, status, entity!);
                  }
                } else {
                  final isConnected = ref.watch(connectivityNotifierProvider);

                  // Respond to connectivity changes
                  if (!isConnected) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      ref.read(notificationServiceProvider).showOfflineMessage(
                        context,
                        onRetry: () {
                          print('Retrying connection...');
                        },
                      );
                    });
                  } else {
                    if (entity!.documentId == 0) {
                      _envelopeDetails(viewModel, context, workFlowId,
                          status == 'Initaite' ? 'Drafts' : 'Drafts', entity!);
                    } else {
                      _envelopeDetails(viewModel, context, entity!.documentId!,
                          status == 'Initaite' ? 'Drafts' : 'Drafts', entity!);
                    }
                  }
                }
              },
            ),
          if (isInitiate & isInside)
            _buildActionItem(
              context: context,
              icon: SvgPicture.asset(AppIcons.bulkSignIcon),
              text: AppLocalizations.of(context)!.initiate,
              onTap: () {
                final isConnected = ref.watch(connectivityNotifierProvider);

                // Respond to connectivity changes
                if (!isConnected) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ref.read(notificationServiceProvider).showOfflineMessage(
                      context,
                      onRetry: () {
                        print('Retrying connection...');
                      },
                    );
                  });
                } else {
                  EMDocumentEntity emDocumentEntity = EMDocumentEntity(
                      documentId: entity!.displayName!,
                      title: entity!.displayName!,
                      status: AppLocalizations.of(context)!.uploading,
                      createdDate: formatDate(entity!.uploadTime!),
                      fileData: fileData!);
                  final documents = [emDocumentEntity];
                  Navigator.pop(context);
                  Map<String, double> progressMap = {
                    '${emDocumentEntity.title}':
                        calculateFileSizeInMBFromBase64(
                            emDocumentEntity.fileData)
                  };
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => SelectedDocumentsList(
                                documents: documents,
                                progressMap: progressMap,
                                onRemoveDocument: (file) {
                                  globalviewModel.removeDocument(file);
                                },
                              )));
                }
              },
            ),
          if (isAttachmentDownload!)
            _buildActionItem(
              context: context,
              icon: SvgPicture.asset(
                AppIcons.downloadIcon,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                    AppColors.brandPrimary600, BlendMode.srcIn),
              ),
              text: AppLocalizations.of(context)!.download,
              onTap: () async {
                final isConnected = ref.watch(connectivityNotifierProvider);

                // Respond to connectivity changes
                if (!isConnected) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ref.read(notificationServiceProvider).showOfflineMessage(
                      context,
                      onRetry: () {
                        print('Retrying connection...');
                      },
                    );
                  });
                } else {
                  await downloadBase64Pdf(
                      context: context,
                      base64String: attachmentEntity!.base64FileData!,
                      fileName: attachmentEntity!.attachmentName,
                      ref: ref);
                }
              },
            ),
          if (isDownload)
            _buildActionItem(
              context: context,
              icon: SvgPicture.asset(
                AppIcons.downloadIcon,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                    AppColors.brandPrimary600, BlendMode.srcIn),
              ),
              text: AppLocalizations.of(context)!.download,
              onTap: () async {
                final isConnected = ref.watch(connectivityNotifierProvider);

                // Respond to connectivity changes
                if (!isConnected) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ref.read(notificationServiceProvider).showOfflineMessage(
                      context,
                      onRetry: () {
                        print('Retrying connection...');
                      },
                    );
                  });
                } else {
                  if (attachmentEntity == null) {
                    _downloadWorkflowDocuments(
                        context: context,
                        workFlowId: workFlowId,
                        ref: ref,
                        documentName: documentName);
                  } else if (attachmentEntity != null) {
                    await downloadBase64Pdf(
                        context: context,
                        base64String: attachmentEntity!.base64FileData!,
                        fileName: attachmentEntity!.attachmentName,
                        ref: ref);
                  }
                }
              },
            ),
          if (isShare)
            _buildActionItem(
              context: context,
              icon: SvgPicture.asset(
                AppIcons.shareIcon,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                    AppColors.brandPrimary600, BlendMode.srcIn),
              ),
              text: AppLocalizations.of(context)!.share,
              onTap: () {
                final isConnected = ref.watch(connectivityNotifierProvider);

                // Respond to connectivity changes
                if (!isConnected) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ref.read(notificationServiceProvider).showOfflineMessage(
                      context,
                      onRetry: () {
                        print('Retrying connection...');
                      },
                    );
                  });
                } else {
                  _shareDocument(context, workFlowId);
                }
              },
            ),
          if (isSigningOrder && status != AppLocalizations.of(context)!.drafts)
            _buildActionItem(
              context: context,
              icon: SvgPicture.asset(
                AppIcons.signingOrderIcon,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                    AppColors.brandPrimary600, BlendMode.srcIn),
              ),
              text: AppLocalizations.of(context)!.signing_order,
              onTap: () {
                final isConnected = ref.watch(connectivityNotifierProvider);

                // Respond to connectivity changes
                if (!isConnected) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ref.read(notificationServiceProvider).showOfflineMessage(
                      context,
                      onRetry: () {
                        print('Retrying connection...');
                      },
                    );
                  });
                } else {
                  ref.invalidate(signingOrderPageProvider);
                  ref.read(workflowIdProvider.notifier).state = workFlowId;
                  Navigator.pop(context);
                  if (isRemarks) {
                    openCustomBottomSheet(
                        context: context,
                        child: SigningOrdersHomeWidget(
                            remarks: entity!.remarks,
                            date: entity!.recalledDate!,
                            declinedDate: entity!.declinedDate));
                  } else {
                    openCustomBottomSheet(
                        context: context, child: SigningOrdersHomeWidget());
                  }
                }
              },
            ),
          if (isCustomStatus == true)
            _buildActionItem(
                context: context,
                icon: SvgPicture.asset(AppIcons.customStatusIcon),
                text: AppLocalizations.of(context)!.custom_status,
                onTap: () {
                  final isConnected = ref.watch(connectivityNotifierProvider);

                  // Respond to connectivity changes
                  if (!isConnected) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      ref.read(notificationServiceProvider).showOfflineMessage(
                        context,
                        onRetry: () {
                          print('Retrying connection...');
                        },
                      );
                    });
                  } else {
                    listCustomStatuses(context, workFlowId, viewModel, ref);
                  }
                }),
          if (isComment && status != AppLocalizations.of(context)!.drafts)
            _buildActionItem(
                context: context,
                icon: SvgPicture.asset(
                  AppIcons.commentIcon,
                  width: 20,
                  height: 20,
                ),
                text: AppLocalizations.of(context)!.comments,
                onTap: () {
                  final isConnected = ref.watch(connectivityNotifierProvider);

                  // Respond to connectivity changes
                  if (!isConnected) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      ref.read(notificationServiceProvider).showOfflineMessage(
                        context,
                        onRetry: () {
                          print('Retrying connection...');
                        },
                      );
                    });
                  } else {
                    ref.invalidate(commentsPageProvider);
                    ref.read(workflowIdProvider.notifier).state = workFlowId;
                    Navigator.pop(context);
                    ref.invalidate(otherActionsPageProvider);
                    openCustomBottomSheet(
                        context: context,
                        child: const CommentsHomePage(),
                        isFlexible: false);
                  }
                }),
          if (isRecallNeeded)
            _buildActionItem(
              context: context,
              icon:
                  SvgPicture.asset(AppIcons.recallIcon, width: 20, height: 20),
              text: AppLocalizations.of(context)!.recall,
              onTap: () {
                final isConnected = ref.watch(connectivityNotifierProvider);

                // Respond to connectivity changes
                if (!isConnected) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ref.read(notificationServiceProvider).showOfflineMessage(
                      context,
                      onRetry: () {
                        print('Retrying connection...');
                      },
                    );
                  });
                } else {
                  _recallDocument(isInside, context, workFlowId);
                }
              },
            ),
          if (isLinkenvelope)
            _buildActionItem(
                context: context,
                icon: SvgPicture.asset(AppIcons.linkenvelopeIcon,
                    width: 20, height: 20),
                text: AppLocalizations.of(context)!.link_envelope,
                onTap: () {
                  final isConnected = ref.watch(connectivityNotifierProvider);

                  // Respond to connectivity changes
                  if (!isConnected) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      ref.read(notificationServiceProvider).showOfflineMessage(
                        context,
                        onRetry: () {
                          print('Retrying connection...');
                        },
                      );
                    });
                  } else {
                    _linkEnvelope(context, workFlowId);
                  }
                }),
          if (isCertificate)
            _buildActionItem(
              context: context,
              icon: SvgPicture.asset(
                AppIcons.certificateIcon,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                    AppColors.brandPrimary600, BlendMode.srcIn),
              ),
              text: AppLocalizations.of(context)!.certificate,
              onTap: () {
                final isConnected = ref.watch(connectivityNotifierProvider);

                // Respond to connectivity changes
                if (!isConnected) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ref.read(notificationServiceProvider).showOfflineMessage(
                      context,
                      onRetry: () {
                        print('Retrying connection...');
                      },
                    );
                  });
                } else {
                  viewModel.getDocumentIds(
                      context,
                      workFlowId.toString(),
                      ref,
                      AppLocalizations.of(context)!.certificate ??
                          'Certificate',
                      '',
                      '');
                }
              },
            ),
          if (isvalidationReport)
            _buildActionItem(
              context: context,
              icon: SvgPicture.asset(
                AppIcons.validationReportIcon,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                    AppColors.brandPrimary600, BlendMode.srcIn),
              ),
              text: AppLocalizations.of(context)!.validation_report ??
                  'Validation report',
              onTap: () {
                final isConnected = ref.watch(connectivityNotifierProvider);

                // Respond to connectivity changes
                if (!isConnected) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ref.read(notificationServiceProvider).showOfflineMessage(
                      context,
                      onRetry: () {
                        print('Retrying connection...');
                      },
                    );
                  });
                } else {
                  _validationReport(
                      context, entity!.documentId!, viewModel, ref);
                }
              },
            ),
          if (isMarkAsInactive)
            _buildActionItem(
                context: context,
                icon: SvgPicture.asset(
                  AppIcons.markAsInactiveIcon,
                  width: 20,
                  height: 20,
                ),
                text: AppLocalizations.of(context)!.mark_as_inactive ??
                    'Mark as inactive',
                onTap: () {
                  final isConnected = ref.watch(connectivityNotifierProvider);

                  // Respond to connectivity changes
                  if (!isConnected) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      ref.read(notificationServiceProvider).showOfflineMessage(
                        context,
                        onRetry: () {
                          print('Retrying connection...');
                        },
                      );
                    });
                  } else {
                    _markAsInactive(context, workFlowId, status, documentId);
                  }
                }),
          if (isSendRemainder)
            _buildActionItem(
                context: context,
                icon: SvgPicture.asset(
                  AppIcons.sendReminderIcon,
                  width: 20,
                  height: 20,
                ),
                text: AppLocalizations.of(context)!.send_reminder ??
                    'Send reminder',
                onTap: () {
                  final isConnected = ref.watch(connectivityNotifierProvider);

                  // Respond to connectivity changes
                  if (!isConnected) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      ref.read(notificationServiceProvider).showOfflineMessage(
                        context,
                        onRetry: () {
                          print('Retrying connection...');
                        },
                      );
                    });
                  } else {
                    _sendReminder(context, workFlowId);
                  }
                }),
          if (!isAttachment!)
            _buildActionItem(
              context: context,
              icon: SvgPicture.asset(
                AppIcons.attachmentIcon,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                    AppColors.brandPrimary600, BlendMode.srcIn),
              ),
              text: AppLocalizations.of(context)!.view_add_attachments ??
                  'View/Add Attachments',
              onTap: () {
                final isConnected = ref.watch(connectivityNotifierProvider);

                // Respond to connectivity changes
                if (!isConnected) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ref.read(notificationServiceProvider).showOfflineMessage(
                      context,
                      onRetry: () {
                        print('Retrying connection...');
                      },
                    );
                  });
                } else {
                  _getAttachments(context, workFlowId, viewModel, ref);
                }
              },
            ),
          if (isRemarks)
            _buildActionItem(
                context: context,
                icon: SvgPicture.asset(
                  AppIcons.commentIcon,
                  width: 20,
                  height: 20,
                  colorFilter: const ColorFilter.mode(
                      AppColors.brandPrimary600, BlendMode.srcIn),
                ),
                text: AppLocalizations.of(context)!.remarks ?? 'Remarks',
                onTap: () {
                  final isConnected = ref.watch(connectivityNotifierProvider);

                  // Respond to connectivity changes
                  if (!isConnected) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      ref.read(notificationServiceProvider).showOfflineMessage(
                        context,
                        onRetry: () {
                          print('Retrying connection...');
                        },
                      );
                    });
                  } else {
                    _getRemarksforEnvelope(context, workFlowId, viewModel, ref);
                  }
                }),
          if (isDelete)
            _buildActionItem(
                context: context,
                icon: SvgPicture.asset(
                  AppIcons.deleteIcon,
                  width: 20,
                  height: 20,
                  colorFilter: const ColorFilter.mode(
                      AppColors.stateRed600, BlendMode.srcIn),
                ),
                text: AppLocalizations.of(context)!.delete ?? 'Delete',
                onTap: () {
                  final isConnected = ref.watch(connectivityNotifierProvider);

                  // Respond to connectivity changes
                  if (!isConnected) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      ref.read(notificationServiceProvider).showOfflineMessage(
                        context,
                        onRetry: () {
                          print('Retrying connection...');
                        },
                      );
                    });
                  } else {
                    if (status != AppLocalizations.of(context)!.attachment) {
                      _deleteEnvelope(context, workFlowId, viewModel, ref);
                    } else {
                      _deleteAttachment(context, attachmentEntity!.documentId,
                          viewModel, ref);
                    }
                  }
                }),
          if (isDocumentLog!)
            _buildActionItem(
                context: context,
                icon: SvgPicture.asset(
                  AppIcons.docLogsIcon,
                  width: 20,
                  height: 20,
                  colorFilter: const ColorFilter.mode(
                      AppColors.brandPrimary700, BlendMode.srcIn),
                ),
                text: AppLocalizations.of(context)!.doc_logs ?? 'Doc logs',
                onTap: () {
                  final isConnected = ref.watch(connectivityNotifierProvider);

                  // Respond to connectivity changes
                  if (!isConnected) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      ref.read(notificationServiceProvider).showOfflineMessage(
                        context,
                        onRetry: () {
                          print('Retrying connection...');
                        },
                      );
                    });
                  } else {
                    Future.delayed(Duration(milliseconds: 200), () {
                      _documentSigningDocLog(context, documentId, ref);
                    });
                  }
                }),
        ],
      ),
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
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 16, vertical: 16),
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
        ),
      ],
    );
  }

  void _recallDocument(bool isInside, BuildContext context, workFlowId) {
    Navigator.pop(context);
    openCustomBottomSheet(
        context: context,
        child: CommonBottomWidgetSheet(
            workFlowId: workFlowId,
            title: AppLocalizations.of(context)!.recall_this_envelope ??
                'Recall this envelope?',
            confirm_button_str:
                AppLocalizations.of(context)!.recall ?? 'Recall',
            subtitle: AppLocalizations.of(context)!
                    .you_wont_be_able_to_undo_this_actin_once_done ??
                'You won\'t be able to undo this action once done',
            hintText_str: AppLocalizations.of(context)!
                    .specify_the_reason_for_recalling_the_document ??
                'Specify the reason for recalling the document',
            status: status,
            documentId: 0,
            isInside: isInside));
  }

  void _markAsInactive(BuildContext context, workflowId, status, documentId) {
    Navigator.pop(context);
    openCustomBottomSheet(
        context: context,
        child: CommonBottomWidgetSheet(
          workFlowId: workFlowId,
          title: AppLocalizations.of(context)!.mark_this_envelope_as_inactive ??
              'Mark this envelope as inactive?',
          confirm_button_str: AppLocalizations.of(context)!.mark_as_inactive ??
              "Mark as inactive",
          hintText_str: '',
          subtitle: AppLocalizations.of(context)!
                  .you_wont_be_able_to_undo_this_actin_once_done ??
              'You won\'t be able to undo this action once done',
          status: status,
          documentId: documentId,
          isInside: isInside,
        ));
  }

  void _sendReminder(BuildContext context, int workFlowId) {
    Navigator.pop(context);
    openCustomBottomSheet(
        context: context,
        child: CommonBottomWidgetSheet(
          workFlowId: workFlowId,
          title:
              '${AppLocalizations.of(context)!.do_you_want_to_send_reminder_to} ${entity!.displayName} ${AppLocalizations.of(context)!.for_signature}',
          confirm_button_str: AppLocalizations.of(context)!.send ?? 'Send',
          hintText_str: '',
          subtitle: '',
          status: status,
          documentId: 0,
          isInside: isInside,
        ));
  }

  void _shareDocument(BuildContext context, int workFlowId) {
    Navigator.pop(context);
    openCustomBottomSheet(
        context: context,
        child: ShareBottomWidgetSheet(workFlowId: workFlowId));
  }

  void _downloadWorkflowDocuments(
      {required int workFlowId,
      required String documentName,
      required BuildContext context,
      required WidgetRef ref}) {
    ref.invalidate(downloadWorkflowDocumentsProvider);
    ref.read(workflowIdProvider.notifier).state = workFlowId;
    ref.read(documentNameProvider.notifier).state = documentName;
    // ref.read(downloadWorkflowDocumentsProvider.notifier).initialzeDownload(workFlowId);
    Navigator.pop(context);

    openCustomBottomSheet(
        context: context,
        child: DownloadWorkflowDocumentsPage(workFlowId: workFlowId));
  }

  void _envelopeDetails(OtherActionsViewmodel viewmodel, BuildContext context,
      int workFlowId, String status, EnvelopeDataEntity entity) async {
    // Navigator.pop(context);
    if ((!GlobalEnvironment.apiBaseUrl
                .startsWith('https://Mobapi.emSigner.com/api') ||
            !GlobalEnvironment.apiBaseUrl
                .startsWith('https://api.emsigner.com')) &&
        status == 'Cosign-Pending') {
      status = 'cosign';
    }
    final envelopedetailsresponse =
        await viewmodel.getEnvelopeDetails(context, workFlowId, status);
    Navigator.pop(context);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => EnvelopeDetailsWidget(
            envelopeDataEntity: entity,
            status: status,
            envelopeRootDetailsEntity: envelopedetailsresponse!),
      ),
    );
    // Navigator.pop(context);
  }

  void _getRemarksforEnvelope(BuildContext context, int workFlowId,
      OtherActionsViewmodel viewModel, WidgetRef ref) {
    viewModel.getRemarks(context, workFlowId, status, true, ref);
  }

  void _getAttachments(BuildContext context, int workflowId,
      OtherActionsViewmodel viewModel, WidgetRef ref) {
    viewModel.getAllAttachments(context, workflowId, ref, false);
  }

  void _validationReport(BuildContext context, int documentId,
      OtherActionsViewmodel viewModel, WidgetRef ref) {
    // validationreportViewModel.getValidationReport(context, workFlowId.toString(), ref);
    viewModel.getValidationReport(context, documentId.toString(), ref);
  }

  String generateDocumentName(String prefix) {
    // Get the current date and time
    final now = DateTime.now();

    // Format the date and time as dd_MM_yyyy_HH_mm_ss
    final formattedDate = DateFormat('dd_MM_yyyy_HH_mm_ss').format(now);

    // Combine the prefix and formatted date
    return '${prefix}_$formattedDate';
  }

  Future<bool> _requestPermission(BuildContext context) async {
    // For Android, use different approach based on SDK version
    if (Platform.isAndroid) {
      final deviceInfo = await DeviceInfoPlugin().androidInfo;

      // Android 13 (SDK 33) and above uses a different permission model
      if (deviceInfo.version.sdkInt >= 33) {
        // Request media permissions for Android 13+
        bool result = await Permission.photos.request().isGranted ||
            await Permission.storage.request().isGranted;
        return result;
      } else {
        // For older Android versions
        PermissionStatus status = await Permission.storage.request();

        if (status.isDenied) {
          status = await Permission.storage.request();
        }

        // Check if permanently denied
        if (status.isPermanentlyDenied) {
          await _showPermanentDenialDialog(context);
          return false;
        }

        return status.isGranted;
      }
    }

    // For other platforms, return true
    return true;
  }

  Future<void> _showPermanentDenialDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.permission_denied ??
              'Permission Denied'),
          content: Text(AppLocalizations.of(context)!
                  .storage_permission_is_permanently_denied_please_enable_it_in_app_settings ??
              'Storage permission is permanently denied. Please enable it in app settings.'),
          actions: <Widget>[
            TextButton(
              child: Text(AppLocalizations.of(context)!.open_settings ??
                  'Open settings'),
              onPressed: () {
                openAppSettings();
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text(AppLocalizations.of(context)!.cancel ?? 'Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> downloadBase64Pdf(
      {required BuildContext context,
      required String base64String,
      String? fileName,
      required WidgetRef ref}) async {
    if (!await _requestPermission(context)) {
      _showPermanentDenialDialog(context);
    }
    try {
      final base64Data = base64String.contains(',')
          ? base64String.split(',').last
          : base64String;
      final bytes = base64Decode(base64Data);
      String dirName = generateDocumentName(documentName);
      Directory? directory;
      if (Platform.isAndroid) {
        final parentDirectory =
            Directory('/storage/emulated/0/Download/eMsigner');
        if (!await parentDirectory.exists()) {
          await parentDirectory.create(recursive: true);
        }
        directory = Directory('${parentDirectory.path}/$dirName');
        if (!await directory.exists()) {
          await directory.create(recursive: true);
        }
      } else if (Platform.isIOS) {
        directory = await getApplicationDocumentsDirectory();
      }

      if (directory == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(AppLocalizations.of(context)
                      ?.could_not_find_download_directory ??
                  'Could not find download directory')),
        );
        return;
      }
      final filePath = '${directory.path}/$fileName';

      // Write bytes to file
      final file = File(filePath);
      await file.writeAsBytes(bytes);
      // Navigator.pop(context); // Close the current bottom sheet
      openCustomBottomSheet(
        context: context,
        child: navigateToDownloadAttachmentWidget(context, filePath, ref),
      );
      // navigateToDownloadAttachmentWidget(context, filePath, ref);
      // Navigator.pop(context);
    } catch (e) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error downloading PDF: $e')),
      );
    }
  }

  void _deleteEnvelope(BuildContext context, int workFlowId,
      OtherActionsViewmodel viewModel, WidgetRef ref) {
    viewModel.deleteEnvelope(context, workFlowId, ref);
  }

  void _downloadCertificate(BuildContext context, int documentId,
      OtherActionsViewmodel viewModel, WidgetRef ref) {
    viewModel.downloadCertificate(context, documentId, ref);
  }

  void listCustomStatuses(BuildContext context, int workFlowId,
      OtherActionsViewmodel viewModel, WidgetRef ref) {
    // Navigator.pop(context);
    viewModel.getCustomStatuses(context, ref, workFlowId);
  }

  void _declineEnvelope(BuildContext context, int workFlowId,
      OtherActionsViewmodel viewModel, WidgetRef ref) {
    openCustomBottomSheet(
        context: context,
        child: CommonBottomWidgetSheet(
            workFlowId: workFlowId,
            title: AppLocalizations.of(context)!.decline_envelope ??
                'Decline envelope?',
            confirm_button_str:
                AppLocalizations.of(context)!.decline ?? 'Decline',
            subtitle: AppLocalizations.of(context)!
                    .you_wont_be_able_to_undo_this_actin_once_done ??
                'You won\'t be able to undo this action once done',
            hintText_str: AppLocalizations.of(context)!
                    .specify_the_reason_for_declining_the_envelope ??
                'Specify the reason for declining the document',
            status: status,
            documentId: 0,
            isInside: isInside));
  }

  DateTime formatDate(String inputDate) {
    final inputFormat = DateFormat('MMM d yyyy HH:mm:ss');

    // Parse the input string into a DateTime object
    final DateTime dateTime = inputFormat.parse(inputDate);

    // Convert the DateTime object into the desired format
    return dateTime;
  }

  double calculateFileSizeInMBFromBase64(String base64String) {
    String sanitizedBase64 = base64String.replaceAll(RegExp(r'\s+'), '');
    int padding = 0;
    if (sanitizedBase64.endsWith('==')) {
      padding = 2;
    } else if (sanitizedBase64.endsWith('=')) {
      padding = 1;
    }
    int fileSizeInBytes = (sanitizedBase64.length * 3) ~/ 4 - padding;
    double fileSizeInMB = fileSizeInBytes / (1024 * 1024);
    return fileSizeInMB;
  }

  void _deleteAttachment(BuildContext context, int? documentId,
      OtherActionsViewmodel viewModel, WidgetRef ref) {
    viewModel.deleteAttachment(documentId!, context, ref);
  }

  void _linkEnvelope(BuildContext context, int workflowId) {
    Navigator.pop(context);
    Navigator.of(context).push(
      MaterialPageRoute(
          builder: (context) => TemplatePage(
                isLinkenvelope: true,
                linkworklfowId: workflowId,
              )),
    );
  }

  void _documentSigningDocLog(
      BuildContext context, int documentId, WidgetRef ref) {
    Navigator.pop(context);
    ref.read(docLogselectedYearProvider.notifier).state =
        DateTime.now().year.toString();
    ref.read(docLogheaderUpdateProvider.notifier).state =
        ref.read(docLogselectedYearProvider);

    openCustomBottomSheet(
      context: context,
      child: IndividualDocumentLogWidget(documentId: documentId),
    );
    // Navigator.pop(context);
  }

  Widget navigateToDownloadAttachmentWidget(
      BuildContext context, String filePath, WidgetRef ref) {
    return Padding(
      padding: EdgeInsetsDirectional.all(16.0),
      child: Column(children: [
        Container(
          child: Column(
            children: [
              Center(
                child: SvgPicture.asset(AppIcons.envelopeIntiated),
              ),
              const SizedBox(
                height: 25,
              ),
              H2Medium(
                text: 'Attachment downloaded',
                color: AppColors.brandNeutral900,
              ),
              const SizedBox(
                height: 4,
              ),
              Container(
                child: B3Regular(
                  text:
                      '${AppLocalizations.of(context)!.file_has_been_successfully_downloaded_at} ${filePath}',
                  color: AppColors.brandNeutral600,
                  softWrap: true,
                  overflow: TextOverflow.visible,
                ),
              )
            ],
          ),
        ),
        const SizedBox(
          height: 40,
        ),
        Row(
          //mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: OutlinedButtonWidget(
                borderColor: AppColors.brandNeutral900,
                labelColor: AppColors.brandNeutral900,
                label: AppLocalizations.of(context)?.cancel ?? 'Cancel',
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ),
            const SizedBox(
              width: 12.0,
            ),
            Expanded(
                child: SolidButtonWidget(
                    label: AppLocalizations.of(context)?.open ?? 'Open',
                    onPressed: () {
                      ref
                          .read(downloadWorkflowDocumentsProvider.notifier)
                          .openFile(filePath ?? '');
                    }))
          ],
        )
      ]),
    ); // Replace with your actual widget
  }
}
