import 'dart:async';

import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/utils/filter_clear_data_utility.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/all_envelopes_search_provder.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/other_actions_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/common_row_for_first_view_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/document_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/envelopes_header.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/widgets/empty_screen_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/all_envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/components/connectivity/connectivity_provider.dart';
import '../../../../../../commons/components/snackbar/app/views/error_snackbar_widget.dart';
import '../../../../../../commons/constants/app_colors.dart';
import '../../../../../../commons/constants/app_icons.dart';
import '../../../../../../commons/presenters/providers/notification_service_provider.dart';
import '../../../../../home_page/app/providers/home_page_provider.dart';
import '../../../providers/comments_page_provider.dart';
import '../../../providers/document_viewer_provider.dart';
import '../../../providers/download_workflow_documents_provider.dart';
import '../../../providers/envelope_list_provider.dart';
import '../../../providers/other_actions_provider.dart';
import '../common_widgets/comments/comments_home_page.dart';
import '../common_widgets/normal_document_viewer_widget.dart';
import '../common_widgets/normal_draft_viewer_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AllEnvelopesWidget extends ConsumerStatefulWidget {
  const AllEnvelopesWidget({super.key});

  @override
  _AllEnvelopesWidgetState createState() => _AllEnvelopesWidgetState();
}

class _AllEnvelopesWidgetState extends ConsumerState<AllEnvelopesWidget> {
  late ScrollController _scrollController;
  final GlobalKey _editButtonKey = GlobalKey();
  bool _isSearchActive = false;
  late TextEditingController _searchController;
  bool onItemClick = false;
  String status = ''; // Add status variable declaration

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _searchController = TextEditingController();

    // Initialize status
    status = ref.read(statusProvider);

    final viewModel = ref.read(allEnvelopesListProvider.notifier);
    viewModel.updateFilter(
        newDocOwner: "",
        newStartDate: "",
        newCategoryName: "",
        newEndDate: "",
        newExpiryEndDate: "",
        newExpiryStartDate: "");

    // Add pagination listener with null safety checks
    _scrollController.addListener(() {
      if (!_scrollController.hasClients) return;
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        status = ref.read(statusProvider); // Update status before checking

        final allEnvelopesListNotifier =
            ref.read(allEnvelopesListProvider.notifier);
        switch (status) {
          case "All envelopes":
            if (!ref.read(allEnvelopesListProvider).isLoading) {
              allEnvelopesListNotifier.getAllEnvelopesList();
            }
            break;
          case "Completed":
            allEnvelopesListNotifier.fetchCompletedList();
            break;
          case "Declined":
            allEnvelopesListNotifier.fetchDeclinedList();
            break;
          case "Recalled":
            allEnvelopesListNotifier.fetchRecalledList();
            break;
        }
      }
    });

    // Add search listener with debounce
    _searchController.addListener(_debounceSearch);
  }

  // Add debounce timer
  Timer? _debounceTimer;
  void _debounceSearch() {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        ref
            .read(searchProvider.notifier)
            .updateSearchQuery(_searchController.text);
      }
    });
  }

  @override
  void dispose() {
    // ref.read(countProvider.notifier).reset();
    _debounceTimer?.cancel();
    _scrollController.dispose();
    _searchController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String status =
        AppLocalizations.of(context)!.all_envelopes ?? 'All envelopes';
    if (!mounted) return const SizedBox.shrink();

    final allEnvelopesListState = ref.watch(allEnvelopesListProvider);
    final searchState = ref.watch(searchProvider);
    final declinedViewModel = ref.read(otherActionsPageProvider.notifier);

    if (onItemClick) {
      return const Scaffold(body: Center(child: BackdropLoader()));
    }
    final searchQuery = searchState.searchQuery.toLowerCase();
    final allEntitiesList = allEnvelopesListState.allentitiesList;

    List<AllEnvelopeDataEntity> filteredEnvelopes = searchQuery.isNotEmpty
        ? allEntitiesList.where((envelope) {
            final displayName = envelope.displayName?.toLowerCase() ?? '';
            return displayName.contains(searchQuery);
          }).toList()
        : allEntitiesList;

    if (allEnvelopesListState.isLoading && allEntitiesList.isEmpty) {
      return const Scaffold(body: Center(child: BackdropLoader()));
    }

    return WillPopScope(
      onWillPop: () async {
        if (!mounted) return true;
        ref
            .read(allEnvelopesListProvider.notifier)
            .updateStatus(AppLocalizations.of(context)!.all_envelopes, context);
        ref.read(countProvider.notifier).reset();
        ClearDataUtility.clearFilterData(ref);
        return true;
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Envelopesheader(
                isBulkSignNeeded: false,
                header_status: AppLocalizations.of(context)!.all_envelopes ??
                    "All envelopes",
                entities: const [],
                allEntities: allEntitiesList,
                editButtonKey: _editButtonKey,
                isSearchActive: _isSearchActive,
                searchController: _searchController,
                onSearchTap: () {
                  if (!mounted) return;
                  setState(() {
                    _isSearchActive = !_isSearchActive;
                    if (!_isSearchActive) {
                      _searchController.clear();
                      ref.read(searchProvider.notifier).resetSearch();
                    }
                  });
                },
              ),
              if (allEntitiesList.isNotEmpty)
                EnvelopeFirstViewWidget(
                    status_str: AppLocalizations.of(context)!.all_envelopes ??
                        "All envelopes"),
              allEnvelopesListState.allentitiesList.isNotEmpty
                  ? Expanded(
                      child: ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsetsDirectional.all(16.0),
                        itemCount: filteredEnvelopes.length +
                            (allEnvelopesListState.isLoading ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index < filteredEnvelopes.length) {
                            print('Inside the Expanded');
                            return _buildDocumentCard(
                              filteredEnvelopes[index],
                              declinedViewModel,
                            );
                          }
                          return const Center(child: BackdropLoader());
                        },
                      ),
                    )
                  : const Expanded(
                      child: Center(child: EmptyScreenWidget()),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDocumentCard(
      AllEnvelopeDataEntity element, OtherActionsViewmodel declinedviewModel) {
    // Null safety check for required fields
    if (element.workFlowId == null) {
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
            showEnevlopeIconBasedonStatus(
                element.status ?? ''), // Add null check
            const SizedBox(width: 10),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  try {
                    final envelopeDataEntity = EnvelopeDataEntity(
                      displayName: element.displayName ?? '', // Add null checks
                      workFlowId: element.workFlowId,
                      uploadTime: element.uploadTime ?? '',
                      lastsignedDate: element.lastsignedDate ?? '',
                      noOfAttachment: element.noOfAttachment ?? 0,
                      originatorId: element.originatorId?.toString() ?? '',
                      status: element.status ?? '',
                      declinedDate: element.declinedDate ?? '',
                      documentId: element.documentId ?? 0,
                      name: element.name ?? '',
                    );

                    final status = element.status ?? '';

                    if (!mounted) return; // Add mounted check

                    if (status != AppLocalizations.of(context)!.recalled &&
                        status != AppLocalizations.of(context)!.declined &&
                        status != AppLocalizations.of(context)!.drafts &&
                        status != AppLocalizations.of(context)!.initiate &&
                        status != AppLocalizations.of(context)!.pending_c &&
                        status != AppLocalizations.of(context)!.inactive &&
                        status != '') {
                      _handleWorkflowTap(context, ref, envelopeDataEntity);
                    } else if (status == AppLocalizations.of(context)!.drafts ||
                        status == AppLocalizations.of(context)!.initiate) {
                      setState(() {
                        onItemClick = true;
                      });
                      showDraftDocument(element.workFlowId!, ref, context);
                    } else if (status ==
                        AppLocalizations.of(context)!.pending_c) {
                      _handleWorkflowTap(context, ref, envelopeDataEntity);
                    } else {
                      declinedviewModel.getRemarks(
                          context, element.workFlowId!, status, false, ref);
                    }
                  } catch (e, stackTrace) {
                    print('Error in card tap: $e\n$stackTrace');
                    // Handle error appropriately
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
                    if (element.status ==
                            AppLocalizations.of(context)!.inactive ||
                        element.status == 'InActive')
                      B5Medium(
                          text:
                              'Inactivated by ${element.actionBy} ${AppLocalizations.of(context)!.on} ${getActionDateTime(element.actionDate) ?? ''}'),
                    if (element.status ==
                        AppLocalizations.of(context)!.completed)
                      B5Medium(
                        text:
                            '${element.status} ${AppLocalizations.of(context)!.on} ${getActionDateTime(element.actionDate ?? '')}',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    B5Medium(
                      text:
                          '${AppLocalizations.of(context)!.by} ${element.name ?? ''} ${AppLocalizations.of(context)!.on} ${getUploadedDateTime(element.uploadTime ?? '')}',
                    ),
                    if (element.status ==
                        AppLocalizations.of(context)!.recalled)
                      B5Medium(
                        text:
                            '${element.status} ${AppLocalizations.of(context)!.by} ${element.name ?? ''} ${AppLocalizations.of(context)!.on} ${getActionDateTime(element.actionDate ?? '')}',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    if (element.noOfComments! > 0)
                      GestureDetector(
                          onTap: () {
                            final isConnected =
                                ref.watch(connectivityNotifierProvider);

                            // Respond to connectivity changes
                            if (!isConnected) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                ref
                                    .read(notificationServiceProvider)
                                    .showOfflineMessage(
                                  context,
                                  onRetry: () {
                                    print('Retrying connection...');
                                  },
                                );
                              });
                            } else {
                              ref.invalidate(commentsPageProvider);
                              ref.read(workflowIdProvider.notifier).state =
                                  element.workFlowId!;
                              // Navigator.pop(context);
                              ref.invalidate(otherActionsPageProvider);
                              openCustomBottomSheet(
                                  context: context,
                                  child: const CommentsHomePage(),
                                  isFlexible: false);
                            }
                          },
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                AppIcons.commentWithDotsIcon,
                                width: 14,
                                height: 14,
                                alignment: Alignment.center,
                              ),
                              B4Medium(text: '${element.noOfComments!}')
                            ],
                          )),
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                try {
                  final envelopeDataEntity = EnvelopeDataEntity(
                    thumbnailBase64: element.thumbnailBase64 ?? '',
                    displayName: element.displayName ?? '',
                    workFlowId: element.workFlowId,
                    uploadTime: element.uploadTime ?? '',
                    lastsignedDate: '',
                    noOfAttachment: element.noOfAttachment ?? 0,
                    originatorId: element.originatorId?.toString() ?? '',
                    status: element.status ==
                            AppLocalizations.of(context)!.pending_c
                        ? AppLocalizations.of(context)!.pending
                        : element.status ?? '',
                    declinedDate: '',
                    documentId: element.documentId ?? 0,
                    name: element.name ?? '',
                    envelopeNo: element.envelopeNo ?? '',
                    categoryName: element.categoryName ?? '',
                    referenceNo: element.referenceNo ?? '',
                  );

                  if (!mounted) return;

                  openCustomBottomSheet(
                      context: context,
                      child: DocumentActionSheet(
                        isDocumentLog: false,
                        isInside: false,
                        documentName: element.displayName!,
                        workFlowId: element.workFlowId!,
                        isRecallNeeded: element.status ==
                                AppLocalizations.of(context)!.co_sign_pending
                            ? true
                            : false,
                        isMarkAsInactive: element.status ==
                                AppLocalizations.of(context)!.co_sign_pending
                            ? true
                            : false,
                        isSendRemainder: element.status ==
                                AppLocalizations.of(context)!.co_sign_pending
                            ? true
                            : false,
                        isLinkenvelope: element.status ==
                                AppLocalizations.of(context)!.completed
                            ? true
                            : false,
                        isCertificate: element.status ==
                                AppLocalizations.of(context)!.completed
                            ? true
                            : false,
                        isvalidationReport: element.status ==
                                AppLocalizations.of(context)!.completed
                            ? true
                            : false,
                        isInitiate: element.status ==
                                AppLocalizations.of(context)!.drafts
                            ? true
                            : false,
                        isComment: (element.status !=
                                    AppLocalizations.of(context)!.declined &&
                                element.status !=
                                    AppLocalizations.of(context)!.recalled &&
                                element.status !=
                                    AppLocalizations.of(context)!.initiate &&
                                element.status !=
                                    AppLocalizations.of(context)!.inactive &&
                                element.status !=
                                    AppLocalizations.of(context)!.purged)
                            ? true
                            : false,
                        isDownload: (element.status !=
                                        AppLocalizations.of(context)!
                                            .declined &&
                                    element.status !=
                                        AppLocalizations.of(context)!
                                            .recalled &&
                                    element.status !=
                                        AppLocalizations.of(context)!
                                            .inactive) &&
                                element.status !=
                                    AppLocalizations.of(context)!.purged
                            ? true
                            : false,
                        isShare: (element.status !=
                                        AppLocalizations.of(context)!
                                            .declined &&
                                    element.status !=
                                        AppLocalizations.of(context)!
                                            .recalled &&
                                    element.status !=
                                        AppLocalizations.of(context)!
                                            .inactive) &&
                                element.status !=
                                    AppLocalizations.of(context)!.purged
                            ? true
                            : false,
                        documentId: 0,
                        isSigningOrder: element.status !=
                                AppLocalizations.of(context)!.drafts &&
                            element.status !=
                                AppLocalizations.of(context)!.initiate,
                        isRemarks: (element.status ==
                                    AppLocalizations.of(context)!.declined ||
                                element.status ==
                                    AppLocalizations.of(context)!.recalled)
                            ? true
                            : false,
                        isDelete: element.status ==
                                AppLocalizations.of(context)!.inactive
                            ? true
                            : false,
                        entity: envelopeDataEntity,
                        status: status == AppLocalizations.of(context)!.initiate
                            ? AppLocalizations.of(context)!.drafts
                            : element.status!,
                        fileData: '',
                        isDecline: false,
                        isAttachment: (element.status ==
                                    AppLocalizations.of(context)!.drafts ||
                                element.status ==
                                    AppLocalizations.of(context)!.initiate ||
                                element.status ==
                                    AppLocalizations.of(context)!.declined ||
                                element.status ==
                                    AppLocalizations.of(context)!.recalled ||
                                element.status ==
                                    AppLocalizations.of(context)!.inactive ||
                                element.status ==
                                    AppLocalizations.of(context)!.purged)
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
    Navigator.of(context).push(MaterialPageRoute(
        builder: (context) => NormalDocumentViewerWidget(
            headerName: entity.displayName!,
            item: entity,
            workflowId: entity.workFlowId!,
            status: entity.status!,
            response: null)));
  }

  void _showErrorSnackBar(BuildContext context, String message) {
    // Check if context is mounted before showing SnackBar
    if (context.mounted) {
      final errorSnackbar = ErrorSnackbarWidget(
        message: message,
        duration: const Duration(seconds: 4),
      );
      ScaffoldMessenger.of(context)
          .showSnackBar(errorSnackbar.createSnackBar());
    }
  }

  void _handleDocumentTap(
      BuildContext context, WidgetRef ref, EnvelopeDataEntity entity) async {
    try {
      final viewModel = ref
          .read(documentDetailsProvider(entity.workFlowId.toString()).notifier);

      await viewModel.getDocumentDetails(
          context, entity.workFlowId!, entity.status!);
      setState(() {
        onItemClick = true;
      });

      final documentDetailsState =
          ref.read(documentDetailsProvider(entity.workFlowId.toString()));
      setState(() {
        onItemClick = false;
      });
      if (documentDetailsState.draftsEntity != null &&
          (documentDetailsState.draftsEntity!.isSuccess ?? false)) {
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => NormalDraftViewerWidget(
                  headerName: entity.displayName!,
                  item: entity,
                  status: status,
                  draftsResponse:
                      documentDetailsState.draftsEntity!.response?[0],
                  attachment: null,
                )));
      } else {
        _showErrorSnackBar(context, 'Unable to fetch document details');
      }
      ref.invalidate(documentDetailsProvider);
    } catch (e) {
      _showErrorSnackBar(context, 'An error occured: ${e.toString()}');
    }
  }

  String getUploadedDateTime(String? uploadTime) {
    bool isValid = isValidDateFormat(uploadTime);
    if (isValid) {
      DateTime parsedDate =
          DateFormat("dd/MM/yyyy HH:mm:ss").parse(uploadTime!);

      // Formatting to desired output
      String formattedDate = DateFormat("MMM dd yyyy").format(parsedDate);
      return formattedDate;
    } else {
      return uploadTime!;
    }
  }

  String getActionDateTime(String? actionDate) {
    try {
      DateTime dateTime = DateFormat("MM/dd/yyyy h:mm:ss a").parse(actionDate!);
      String formattedDate = DateFormat("MMM dd,yyyy").format(dateTime);
      return formattedDate;
    } catch (e) {
      return '';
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

  Widget showEnevlopeIconBasedonStatus(String? status) {
    if (status == AppLocalizations.of(context)!.pending_c) {
      return SvgPicture.asset(AppIcons.envelopeIcon);
    } else if (status == AppLocalizations.of(context)!.co_sign_pending) {
      return SvgPicture.asset(AppIcons.waitingForOthersIcon);
    } else if (status == AppLocalizations.of(context)!.completed) {
      return SvgPicture.asset(AppIcons.completedIcon);
    } else if (status == AppLocalizations.of(context)!.drafts ||
        status == AppLocalizations.of(context)!.initiate) {
      return SvgPicture.asset(AppIcons.draftIcon);
    } else if (status == AppLocalizations.of(context)!.recalled) {
      return SvgPicture.asset(AppIcons.recalleddocIcon);
    } else if (status == AppLocalizations.of(context)!.declined) {
      return SvgPicture.asset(AppIcons.declinedIcon);
    } else if (status == AppLocalizations.of(context)!.inactive ||
        status == 'InActive') {
      return SvgPicture.asset(AppIcons.inactiveIcon);
    } else if (status == AppLocalizations.of(context)!.purged) {
      return SvgPicture.asset(AppIcons.purgedIcon);
    } else {
      return const SizedBox.shrink();
    }
  }

  Future<void> showDraftDocument(
      int i, WidgetRef ref, BuildContext context) async {
    await ref.read(homePageProvider.notifier).handleDraftClick(i, ref, context);
    setState(() {
      onItemClick = false;
    });
  }
}
