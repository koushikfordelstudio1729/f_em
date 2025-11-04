import 'package:em_signer_flutter/commons/components/snackbar/app/views/info_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/comments_page_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/document_viewer_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/comments/comments_home_page.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/document_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/envelope_details_bottom_widget_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/normal_document_viewer_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/enable_location_services_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/location_ask_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/outside_geofencing_area_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/components/connectivity/connectivity_provider.dart';
import '../../../../../../commons/components/text/app/views/custom_text_library.dart';
import '../../../../../../commons/constants/app_colors.dart';
import '../../../../../../commons/constants/app_icons.dart';
import '../../../../../../commons/presenters/providers/notification_service_provider.dart';
import '../../../../../home_page/app/providers/geo_fence_provider.dart';
import '../../../providers/download_workflow_documents_provider.dart';
import '../../../providers/other_actions_provider.dart';

class CardListTile extends ConsumerStatefulWidget {
  final EnvelopeDataEntity entity;
  final String status;
  final GlobalKey? longpresselementKey;
  final GlobalKey? threeDotselementsKey;
  final GlobalKey? elementKey;

  const CardListTile(
      {super.key,
      required this.entity,
      required this.status,
      this.longpresselementKey,
      this.elementKey,
      this.threeDotselementsKey});
  @override
  CardListTileState createState() => CardListTileState();
}

class CardListTileState extends ConsumerState<CardListTile> {
  bool onItemClick = false;

  @override
  Widget build(BuildContext context) {
    final documentDetailsState =
        ref.read(documentDetailsProvider(widget.entity.workFlowId.toString()));
    final declinedviewModel = ref.read(otherActionsPageProvider.notifier);
    final homePageState = ref.watch(authProvider);
    if (documentDetailsState.isLoading!) {
      return const Center(child: BackdropLoader());
    }
    if (onItemClick) {
      return const Center(child: BackdropLoader());
    }

    void handleDocumentTap() async {
      final geoFenceStatus = ref.watch(geofenceStatusProvider);

      switch (geoFenceStatus.status) {
        case GeoFenceStatus.noGeofenceRequired:
        case GeoFenceStatus.withinGeofence:
          // User can proceed to signing
          context.pushNamed(
            'DocumentSigningPage',
            pathParameters: {'workflowId': widget.entity.workFlowId.toString()},
            queryParameters: {
              'templateId': widget.entity.templateId.toString(),
            },
          );
          break;

        case GeoFenceStatus.outsideGeofence:
          openCustomBottomSheet(
            context: context,
            child: const OutsideGeofencingAreaWidget(),
          );
          break;

        case GeoFenceStatus.permissionNeeded:
          showLocationPermissionDialog();
          break;

        case GeoFenceStatus.serviceDisabled:
          openCustomBottomSheet(
            context: context,
            child: const EnableLocationServicesWidget(),
          );
          break;

        case GeoFenceStatus.locationUnavailable:
        case GeoFenceStatus.initializing:
          ScaffoldMessenger.of(context).showSnackBar(
            const InfoSnackbarWidget(
                    message: 'Fetching your location, please wait...')
                .createSnackBar(),
          );
          break;
      }
    }

    return Container(
      margin: const EdgeInsetsDirectional.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.brandNeutral100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: GestureDetector(
        onLongPress: () async {
          if (widget.status != AppLocalizations.of(context)!.drafts &&
              widget.status != AppLocalizations.of(context)!.initiate) {
            final envelopedetailsresponse =
                await declinedviewModel.getEnvelopeDetails(
                    context, widget.entity.workFlowId!, widget.status);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => EnvelopeDetailsWidget(
                    envelopeDataEntity: widget.entity,
                    status: widget.status,
                    envelopeRootDetailsEntity: envelopedetailsresponse!),
              ),
            );
          } else {
            final envelopeDetailsResponse =
                await declinedviewModel.getEnvelopeDetails(
                    context,
                    widget.entity.documentId!,
                    AppLocalizations.of(context)!.drafts);

            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => EnvelopeDetailsWidget(
                    envelopeDataEntity: widget.entity,
                    status: AppLocalizations.of(context)!.drafts,
                    envelopeRootDetailsEntity: envelopeDetailsResponse!),
              ),
            );
          }
        },
        onTap: () {
          if (widget.status == AppLocalizations.of(context)!.pending_c) {
            final isConnected = ref.watch(connectivityNotifierProvider);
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
              handleDocumentTap();
            }
          }
          if (widget.status != AppLocalizations.of(context)!.recalled &&
              widget.status != AppLocalizations.of(context)!.declined &&
              widget.status != AppLocalizations.of(context)!.drafts &&
              widget.status != AppLocalizations.of(context)!.purged &&
              widget.status != AppLocalizations.of(context)!.pending_c) {
            final isConnected = ref.watch(connectivityNotifierProvider);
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
              _handleWorkflowTap(context, ref);
            }
          } else if (widget.status == AppLocalizations.of(context)!.drafts) {
            final isConnected = ref.watch(connectivityNotifierProvider);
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
              setState(() {
                onItemClick = true;
              });
              showDraftDocument(widget.entity.documentId!, ref, context);
            }
          } else if (widget.status == AppLocalizations.of(context)!.recalled ||
              widget.status == AppLocalizations.of(context)!.declined) {
            final isConnected = ref.watch(connectivityNotifierProvider);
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
              declinedviewModel.getRemarks(context, widget.entity.workFlowId!,
                  widget.status, false, ref);
            }
          }
        },
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
              vertical: 8, horizontal: 10),
          child: Row(
            key: widget.longpresselementKey,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (widget.status == AppLocalizations.of(context)!.completed ||
                  widget.status == AppLocalizations.of(context)!.declined ||
                  widget.status ==
                      AppLocalizations.of(context)!.co_sign_pending ||
                  widget.status == AppLocalizations.of(context)!.recalled ||
                  widget.status == AppLocalizations.of(context)!.inactive ||
                  widget.status == AppLocalizations.of(context)!.pending_c)
                SvgPicture.asset(
                  AppIcons.envelopeIcon,
                  width: 20,
                  height: 20,
                  alignment: Alignment.center,
                ),
              if (widget.status == AppLocalizations.of(context)!.drafts ||
                  widget.status == AppLocalizations.of(context)!.purged)
                Padding(
                    padding: const EdgeInsetsDirectional.all(4.0),
                    child: SvgPicture.asset(AppIcons.documentIcon,
                        alignment: Alignment.center)),
              const SizedBox(
                width: 12,
              ),
              Expanded(
                  key: widget.elementKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      B3Bold(
                        text: widget.entity.displayName ?? '',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      if (widget.status ==
                              AppLocalizations.of(context)!.co_sign_pending &&
                          widget.entity.lastsignedDate != 'N/A')
                        B4Thin(
                            text: widget.entity.lasteSignedBy != null &&
                                    widget.entity.lasteSignedBy!.isNotEmpty
                                ? '${AppLocalizations.of(context)!.last_signed_reviewed_by} ${widget.entity.lasteSignedBy} ${AppLocalizations.of(context)!.on} ${formatDatewithTime(widget.entity.lastsignedDate!)}'
                                : '${AppLocalizations.of(context)!.last_signed_on} ${formatDatewithTime(widget.entity.lastsignedDate!)}'),
                      if (widget.status ==
                          AppLocalizations.of(context)!.completed)
                        B4Medium(
                            text:
                                '${AppLocalizations.of(context)!.completed_on} ${widget.entity.lastsignedDate ?? 'Unknown'}',
                            color: AppColors.brandNeutral500),
                      if (widget
                              .status ==
                          AppLocalizations.of(context)!.inactive)
                        B4Medium(
                            text:
                                '${AppLocalizations.of(context)!.inactived_by} ${widget.entity.initiatedBy ?? 'Unknown'} on ${widget.entity.inactivedOn != null ? formatdifferentDate(widget.entity.inactivedOn!) : 'Unknown'}',
                            color: AppColors.brandNeutral500),
                      if (widget.status == AppLocalizations.of(context)!.purged)
                        B5Medium(
                            text: formatdifferentDate(widget.entity.purgedOn!)),
                      if (widget
                              .status ==
                          AppLocalizations.of(context)!.declined)
                        B5Medium(
                            text:
                                '${AppLocalizations.of(context)!.declined_by} ${widget.entity.declinedBy ?? 'Unknown'} on ${widget.entity.declinedDate != null ? formatDate(widget.entity.declinedDate!) : 'Unknown'}',
                            color: AppColors.brandNeutral500),
                      if (widget
                              .status ==
                          AppLocalizations.of(context)!.recalled)
                        B5Medium(
                            text:
                                '${AppLocalizations.of(context)!.recalled_by} ${widget.entity.initiatedBy ?? 'Unknown'} on ${widget.entity.recalledDate != null ? formatDate(widget.entity.recalledDate!) : 'Unknown'}',
                            color: AppColors.brandNeutral500),
                      B5Medium(
                          text: (widget.status ==
                                      AppLocalizations.of(context)!.drafts ||
                                  widget.status ==
                                      AppLocalizations.of(context)!.pending_c ||
                                  widget.status ==
                                      AppLocalizations.of(context)!.completed ||
                                  widget.status ==
                                      AppLocalizations.of(context)!.declined ||
                                  widget.status ==
                                      AppLocalizations.of(context)!.recalled ||
                                  widget.status ==
                                      AppLocalizations.of(context)!.inactive)
                              ? '${AppLocalizations.of(context)!.by} ${widget.entity.initiatedBy} ${AppLocalizations.of(context)!.on} ${formatDate(widget.entity.uploadTime!)}'
                              : '',
                          color: AppColors.brandNeutral500),
                      if (widget.status ==
                              AppLocalizations.of(context)!.pending_c &&
                          widget.entity.noOfAttachment != 0)
                        Row(
                          children: [
                            if (widget.entity.noOfAttachment != 0)
                              SvgPicture.asset(
                                AppIcons.attachmentIcon,
                                width: 12,
                                height: 12,
                                color: AppColors.brandNeutral500,
                                alignment: Alignment.center,
                              ),
                            B5Medium(
                                text:
                                    ' ${widget.entity.noOfAttachment} ${AppLocalizations.of(context)!.documents_attached}',
                                color: AppColors.brandNeutral500),
                          ],
                        ),
                      if (widget.entity.noOfComments! > 0)
                        GestureDetector(
                            onTap: () {
                              final isConnected =
                                  ref.watch(connectivityNotifierProvider);

                              // Respond to connectivity changes
                              if (!isConnected) {
                                WidgetsBinding.instance
                                    .addPostFrameCallback((_) {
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
                                    widget.entity.workFlowId!;
                                // Navigator.pop(context);
                                ref.invalidate(otherActionsPageProvider);
                                openCustomBottomSheet(
                                    context: context,
                                    child: const CommentsHomePage(),
                                    isFlexible: false);
                              }
                            },
                            child: Column(
                              children: [
                                const SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      AppIcons.commentWithDotsIcon,
                                      width: 14,
                                      height: 14,
                                      alignment: Alignment.center,
                                    ),
                                    const SizedBox(
                                      width: 4,
                                    ),
                                    B4Medium(
                                        text: '${widget.entity.noOfComments!}'),
                                  ],
                                ),
                              ],
                            )),
                    ],
                  )),
              const SizedBox(
                width: 12,
              ),
              if (widget.entity.status !=
                      AppLocalizations.of(context)!.purged &&
                  widget.entity.status != AppLocalizations.of(context)!.voided)
                GestureDetector(
                  key: widget.threeDotselementsKey,
                  onTap: () {
                    if (widget.status ==
                        AppLocalizations.of(context)!.inactive) {
                      openCustomBottomSheet(
                        context: context,
                        child: DocumentActionSheet(
                          isInside: false,
                          documentName: widget.entity.displayName!,
                          workFlowId: widget.entity.workFlowId!,
                          isRecallNeeded: false,
                          isMarkAsInactive: false,
                          isSendRemainder: false,
                          isLinkenvelope: false,
                          isCertificate: false,
                          isvalidationReport: false,
                          isComment: false,
                          isInitiate: false,
                          isDownload: false,
                          isShare: false,
                          documentId: 0,
                          isRemarks: false,
                          isDelete: true,
                          isSigningOrder: false,
                          entity: widget.entity,
                          status: widget.status,
                          fileData: '',
                          isDecline: false,
                          isAttachment: false,
                        ),
                      );
                    }
                    if (widget.status ==
                        AppLocalizations.of(context)!.completed) {
                      openCustomBottomSheet(
                          context: context,
                          child: DocumentActionSheet(
                            isInside: false,
                            documentName: widget.entity.displayName!,
                            workFlowId: widget.entity.workFlowId!,
                            isRecallNeeded: false,
                            isMarkAsInactive: false,
                            isSigningOrder: true,
                            isSendRemainder: false,
                            isLinkenvelope: true,
                            isCertificate: true,
                            documentId: widget.entity.documentId!,
                            isvalidationReport: true,
                            isComment: true,
                            isCustomStatus: true,
                            isInitiate: false,
                            isDownload: true,
                            isShare: true,
                            isRemarks: false,
                            isDelete: false,
                            entity: widget.entity,
                            status: widget.status,
                            fileData: '',
                            isDecline: false,
                            isAttachment: false,
                          ));
                    } else if (widget.status ==
                        AppLocalizations.of(context)!.co_sign_pending) {
                      openCustomBottomSheet(
                          context: context,
                          child: DocumentActionSheet(
                            isInside: false,
                            documentName: widget.entity.displayName!,
                            workFlowId: widget.entity.workFlowId!,
                            isRecallNeeded:
                                homePageState.user!.subscriberId.toString() ==
                                        widget.entity.originatorId
                                    ? true
                                    : false,
                            isSigningOrder: true,
                            isMarkAsInactive:
                                homePageState.user!.subscriberId.toString() ==
                                        widget.entity.originatorId
                                    ? true
                                    : false,
                            isSendRemainder: true,
                            isLinkenvelope: false,
                            isCertificate: false,
                            isvalidationReport: false,
                            isComment: true,
                            isInitiate: false,
                            isDownload: true,
                            documentId: widget.entity.documentId!,
                            isShare: true,
                            isRemarks: false,
                            isDelete: false,
                            entity: widget.entity,
                            status: widget.status,
                            fileData: '',
                            isDecline: false,
                            isAttachment: false,
                          ));
                    } else if (widget.status ==
                        AppLocalizations.of(context)!.pending_c) {
                      openCustomBottomSheet(
                          context: context,
                          child: DocumentActionSheet(
                            isInside: false,
                            documentName: widget.entity.displayName!,
                            workFlowId: widget.entity.workFlowId!,
                            isRecallNeeded: false,
                            isSigningOrder: true,
                            isMarkAsInactive: false,
                            isSendRemainder: false,
                            isLinkenvelope: false,
                            isCertificate: false,
                            isvalidationReport: false,
                            isComment: true,
                            isInitiate: false,
                            documentId: widget.entity.documentId!,
                            isDownload: true,
                            isShare: true,
                            isRemarks: false,
                            isDelete: false,
                            entity: widget.entity,
                            status: widget.status,
                            fileData: '',
                            isDecline: false,
                            isAttachment: false,
                          ));
                    } else if (widget.status ==
                        AppLocalizations.of(context)!.declined) {
                      openCustomBottomSheet(
                          context: context,
                          child: DocumentActionSheet(
                            isInside: false,
                            documentName: widget.entity.displayName!,
                            workFlowId: widget.entity.workFlowId!,
                            isRecallNeeded: false,
                            isSigningOrder: true,
                            isMarkAsInactive: false,
                            isSendRemainder: false,
                            isLinkenvelope: false,
                            isCertificate: false,
                            isvalidationReport: false,
                            isComment: false,
                            isInitiate: false,
                            isDownload: false,
                            isShare: false,
                            documentId: widget.entity.documentId!,
                            isRemarks: true,
                            isDelete: false,
                            entity: widget.entity,
                            status: widget.status,
                            fileData: '',
                            isDecline: false,
                            isAttachment: true,
                          ));
                    } else if (widget.status ==
                        AppLocalizations.of(context)!.recalled) {
                      openCustomBottomSheet(
                          context: context,
                          child: DocumentActionSheet(
                            isInside: false,
                            documentName: widget.entity.displayName!,
                            workFlowId: widget.entity.workFlowId!,
                            isRecallNeeded: false,
                            isSigningOrder: true,
                            isMarkAsInactive: false,
                            isSendRemainder: false,
                            isLinkenvelope: false,
                            documentId: widget.entity.documentId!,
                            isCertificate: false,
                            isvalidationReport: false,
                            isComment: false,
                            isInitiate: false,
                            isDownload: false,
                            isShare: false,
                            isRemarks: true,
                            isDelete: false,
                            entity: widget.entity,
                            status: widget.status,
                            fileData: '',
                            isDecline: false,
                            isAttachment: true,
                          ));
                    } else if (widget.status ==
                            AppLocalizations.of(context)!.drafts ||
                        widget.status ==
                            AppLocalizations.of(context)!.initiate) {
                      openCustomBottomSheet(
                          context: context,
                          child: DocumentActionSheet(
                            isInside: false,
                            documentName: widget.entity.displayName!,
                            workFlowId: widget.entity.workFlowId!,
                            isRecallNeeded: false,
                            isSigningOrder: false,
                            isMarkAsInactive: true,
                            isSendRemainder: false,
                            isLinkenvelope: false,
                            isCertificate: false,
                            documentId: widget.entity.documentId!,
                            isvalidationReport: false,
                            isComment: true,
                            isInitiate: true,
                            isDownload: false,
                            isShare: true,
                            isRemarks: false,
                            isDelete: false,
                            entity: widget.entity,
                            status: widget.status,
                            fileData: '',
                            isDecline: false,
                            isAttachment: true,
                          ));
                    }
                  },
                  child: widget.status != AppLocalizations.of(context)!.purged
                      ? SvgPicture.asset(
                          AppIcons.moreIcon,
                          alignment: Alignment.center,
                        )
                      : const SizedBox.shrink(),
                )
            ],
          ),
        ),
      ),
    );
  }

  void _handleWorkflowTap(BuildContext context, WidgetRef ref) async {
    Navigator.of(context).push(MaterialPageRoute(
        builder: (context) => NormalDocumentViewerWidget(
            headerName: widget.entity.displayName!,
            item: widget.entity,
            workflowId: widget.entity.workFlowId!,
            status: widget.status,
            response: null)));
  }

  String formatDate(String inputDate) {
    try {
      DateTime parsedDate = DateFormat('dd/MM/yyyy HH:mm:ss').parse(inputDate);
      String formattedDate =
          '${DateFormat('MMM d').format(parsedDate)} ${DateFormat('yyyy').format(parsedDate)}';
      return formattedDate;
    } catch (e) {
      return '';
    }
  }

  String formatDatewithTime(String inputDate) {
    try {
      DateTime parsedDate = DateFormat('dd/MM/yyyy HH:mm:ss').parse(inputDate);
      String formattedDate =
          '${DateFormat('MMM d').format(parsedDate)} ${DateFormat('yyyy').format(parsedDate)} ${DateFormat('hh:mm:ss').format(parsedDate)}';
      return formattedDate;
    } catch (e) {
      return '';
    }
  }

  String formatdifferentDate(String inputDate) {
    try {
      DateTime parsedDate = DateFormat('MM/dd/yyyy HH:mm:ss').parse(inputDate);
      String formattedDate =
          '${DateFormat('MMM d').format(parsedDate)} ${DateFormat('yyyy').format(parsedDate)}';
      return formattedDate;
    } catch (e) {
      return '';
    }
  }

  Future<void> showDraftDocument(
      int documentId, WidgetRef ref, BuildContext context) async {
    final geoFenceStatus = ref.watch(geofenceStatusProvider);

    switch (geoFenceStatus.status) {
      case GeoFenceStatus.noGeofenceRequired:
      case GeoFenceStatus.withinGeofence:
        await ref
            .read(homePageProvider.notifier)
            .handleDraftClick(widget.entity.documentId!, ref, context);
        setState(() {
          onItemClick = false;
        });
        break;

      case GeoFenceStatus.outsideGeofence:
        openCustomBottomSheet(
          context: context,
          child: const OutsideGeofencingAreaWidget(),
        );
        break;

      case GeoFenceStatus.permissionNeeded:
        showLocationPermissionDialog();
        break;

      case GeoFenceStatus.serviceDisabled:
        openCustomBottomSheet(
          context: context,
          child: const EnableLocationServicesWidget(),
        );
        break;

      case GeoFenceStatus.locationUnavailable:
      case GeoFenceStatus.initializing:
        ScaffoldMessenger.of(context).showSnackBar(
          const InfoSnackbarWidget(
                  message: 'Fetching your location, please wait...')
              .createSnackBar(),
        );
        break;
    }
  }

  void showLocationPermissionDialog() async {
    final permissionStatus = await Geolocator.checkPermission();
    if (permissionStatus == LocationPermission.denied ||
        permissionStatus == LocationPermission.deniedForever) {
      openCustomBottomSheet(
        context: context,
        child: const LocationAskWidget(),
      );
    } else {
      // Permission already granted, just need to wait for location
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const InfoSnackbarWidget(
                  message:
                      'Location permission is already granted, initializing location...')
              .createSnackBar(),
        );
      }
    }
  }
}
