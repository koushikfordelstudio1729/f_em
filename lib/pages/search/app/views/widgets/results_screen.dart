import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/other_actions_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/document_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/normal_document_viewer_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/search/app/providers/search_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class ResultsScreen extends ConsumerStatefulWidget {
  const ResultsScreen({super.key});

  @override
  ConsumerState<ResultsScreen> createState() => ResultsScreenState();
}

class ResultsScreenState extends ConsumerState<ResultsScreen> {
  // late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    // _scrollController = ScrollController();

    // final viewModel = ref.read(allEnvelopesListProvider.notifier);
    // final searchViewModel = ref.read(searchPageProvider.notifier);

    // viewModel.updateFilter(
    //     newDocOwner: "",
    //     newDeclinedBy: "",
    //     newDeclinedDate: "",
    //     newInactiveDate: "",
    //     newPurgedDate: "",
    //     newRecalledDate: "",
    //     newStartDate: "",
    //     newVoidedDate: "");

    // _scrollController.addListener(() {
    //   if (!_scrollController.hasClients) return;
    //   if (_scrollController.position.pixels ==
    //       _scrollController.position.maxScrollExtent) {
    //     if (!ref.read(searchPageProvider).isLoading) {
    //       searchViewModel.getAllEnvelopes(ref);
    //     }
    //   }
    // });
  }

  @override
  void dispose() {
    // _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchPageState = ref.watch(searchPageProvider);
    final envelopes = searchPageState.filteredEnvelopes;

    return ListView.builder(
      // controller: _scrollController,
      padding: const EdgeInsets.only(
          top: 12.0, left: 16.0, right: 16.0, bottom: 32.0),
      itemCount: envelopes.length + (searchPageState.isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index < envelopes.length) {
          return _buildDocumentCard(
            envelopes[index],
            context,
            ref,
          );
        }
        return const Center(
          child: CustomLoader(width: 54, height: 54),
        );
      },
    );
  }
}

Widget showEnevlopeIconBasedonStatus(String? status) {
  if (status == 'Pending') {
    return SvgPicture.asset(AppIcons.envelopeIcon);
  } else if (status == 'Cosign-Pending') {
    return SvgPicture.asset(AppIcons.waitingForOthersIcon);
  } else if (status == 'Completed') {
    return SvgPicture.asset(AppIcons.completedIcon);
  } else if (status == 'Drafts' || status == 'Initiate') {
    return SvgPicture.asset(AppIcons.draftIcon);
  } else if (status == 'Recalled') {
    return SvgPicture.asset(AppIcons.recalleddocIcon);
  } else if (status == 'Declined') {
    return SvgPicture.asset(AppIcons.declinedIcon);
  } else if (status == 'Inactive') {
    return SvgPicture.asset(AppIcons.inactiveIcon);
  } else if (status == 'purged') {
    return SvgPicture.asset(AppIcons.purgedIcon);
  } else {
    return const SizedBox.shrink();
  }
}

Widget _buildDocumentCard(
    EnvelopeDataEntity element, BuildContext context, WidgetRef ref) {
  if (element.workFlowId == null && element.status == 'Drafts') {
    return const SizedBox.shrink();
  }

  return Container(
    margin: const EdgeInsetsDirectional.all(8),
    decoration: BoxDecoration(
      color: AppColors.brandNeutral100,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Padding(
      padding: const EdgeInsetsDirectional.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          showEnevlopeIconBasedonStatus(element.status ?? ''),
          const SizedBox(width: 10),
          Expanded(
            child: GestureDetector(
              onTap: () {
                try {
                  final status = element.status ?? '';

                  if (!context.mounted) return; // Add mounted check

                  if (status != 'Recalled' &&
                      status != 'Declined' &&
                      status != 'Drafts' &&
                      status != 'Initiate' &&
                      status != 'Pending') {
                    _handleWorkflowTap(context, ref, element);
                  } else if (status == 'Drafts' || status == 'Initiate') {
                    _handleDocumentTap(context, ref, element);
                  } else if (status == 'Pending') {
                    context.pushNamed(
                      'DocumentSigningPage',
                      pathParameters: {
                        'workflowId': element.workFlowId.toString()
                      },
                      queryParameters: {
                        'templateId': element.templateId.toString(),
                      },
                    );
                  } else {
                    ref.read(otherActionsPageProvider.notifier).getRemarks(
                        context, element.workFlowId!, status, false, ref);
                  }
                } catch (e, stackTrace) {
                  print('Error in card tap: $e\n$stackTrace');
                }
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  B3Bold(
                    text: element.displayName ?? '',
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 4),
                  if (element.status == 'Completed')
                    B5Medium(
                      text:
                          '${element.status} on ${getUploadedDateTime(element.uploadTime ?? '')}',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  B5Medium(
                    text:
                        'By ${element.name ?? ''} on ${getUploadedDateTime(element.uploadTime ?? '')}',
                  ),
                  if (element.status == 'Recalled')
                    B5Medium(
                      text:
                          '${element.status} by ${element.name ?? ''} on ${getUploadedDateTime(element.uploadTime ?? '')}',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              try {
                if (!context.mounted) return;

                openCustomBottomSheet(
                    context: context,
                    child: DocumentActionSheet(
                      isInside: false,
                      documentName: element.displayName!,
                      workFlowId: element.workFlowId!,
                      isRecallNeeded:
                          element.status == 'Cosign-Pending' ? true : false,
                      isMarkAsInactive:
                          element.status == 'Cosign-Pending' ? true : false,
                      isSendRemainder:
                          element.status == 'Cosign-Pending' ? true : false,
                      isLinkenvelope:
                          element.status == 'Completed' ? true : false,
                      isCertificate:
                          element.status == 'Completed' ? true : false,
                      isDocumentLog: (element.status == 'Completed' ||
                              element.status == 'Cosign-Pending' ||
                              element.status == 'Pending')
                          ? true
                          : false,
                      isvalidationReport:
                          element.status == 'Completed' ? true : false,
                      isInitiate: element.status == 'Drafts' ? true : false,
                      isComment: (element.status != 'Declined' &&
                              element.status != 'Recalled' &&
                              element.status != 'Initiate' &&
                              element.status != 'Inactive' &&
                              element.status != 'Purged')
                          ? true
                          : false,
                      isDownload: (element.status != 'Declined' &&
                                  element.status != 'Recalled' &&
                                  element.status != 'Inactive') &&
                              element.status != 'Purged'
                          ? true
                          : false,
                      isShare: (element.status != 'Declined' &&
                                  element.status != 'Recalled' &&
                                  element.status != 'Inactive') &&
                              element.status != 'Purged'
                          ? true
                          : false,
                      documentId: 0,
                      isSigningOrder: element.status != 'Drafts' &&
                          element.status != 'Initiate',
                      isRemarks: (element.status == "Declined" ||
                              element.status == 'Recalled')
                          ? true
                          : false,
                      isDelete: element.status == 'Inactive' ? true : false,
                      entity: element,
                      status: element.status == 'Initiate'
                          ? 'Drafts'
                          : element.status!,
                      fileData: '',
                      isDecline: false,
                      isAttachment: (element.status == 'Drafts' ||
                              element.status == 'Initiate' ||
                              element.status == 'Declined' ||
                              element.status == 'Recalled' ||
                              element.status == 'Inactive' ||
                              element.status == 'Purged')
                          ? true
                          : false,
                    ));
              } catch (e, stackTrace) {
                print('Error in more options: $e\n$stackTrace');
                // Handle error appropriately
              }
            },
            child: SvgPicture.asset(
              AppIcons.moreIcon,
              colorFilter: const ColorFilter.mode(
                  AppColors.brandNeutral400, BlendMode.srcIn),
            ),
          )
        ],
      ),
    ),
  );
}

void _handleWorkflowTap(
    BuildContext context, WidgetRef ref, EnvelopeDataEntity entity) async {
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (context) => NormalDocumentViewerWidget(
          headerName: entity.displayName!,
          item: entity,
          workflowId: entity.workFlowId!,
          status: entity.status,
          response: null),
    ),
  );
}

_handleDocumentTap(
    BuildContext context, WidgetRef ref, EnvelopeDataEntity entity) async {
  await ref
      .read(homePageProvider.notifier)
      .handleDraftClick(entity.documentId!, ref, context);
}

String getUploadedDateTime(String? uploadTime) {
  bool isValid = isValidDateFormat(uploadTime);
  if (isValid) {
    DateTime parsedDate = DateFormat("dd/MM/yyyy HH:mm:ss").parse(uploadTime!);

    // Formatting to desired output
    String formattedDate = DateFormat("MMM dd yyyy").format(parsedDate);
    return formattedDate;
  } else {
    return uploadTime!;
  }
}

bool isValidDateFormat(String? uploadTime) {
  try {
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm:ss');
    final date = dateFormat.parseStrict(uploadTime!);
    return true;
  } catch (e) {
    return false;
  }
}
