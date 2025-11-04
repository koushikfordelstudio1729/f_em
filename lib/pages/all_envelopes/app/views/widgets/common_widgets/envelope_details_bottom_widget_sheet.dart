import 'dart:convert';

import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/common_card_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/normal_document_viewer_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/remarks_box.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../../../commons/constants/app_icons.dart';
import '../../../../../../commons/constants/app_images.dart';
import '../../../../../../commons/utils/open_custom_bottom_sheet.dart';
import '../../../../../../commons/utils/services/centralized_local_storage_service.dart';
import '../../../../../home_page/app/providers/home_page_provider.dart';
import '../../../providers/comments_page_provider.dart';
import '../../../providers/download_workflow_documents_provider.dart';
import '../../../providers/other_actions_provider.dart';
import 'comments/comments_home_page.dart';

class EnvelopeDetailsWidget extends ConsumerStatefulWidget {
  final EnvelopeDataEntity envelopeDataEntity;
  final String status;
  final EnvelopeDetailsEntity? envelopeRootDetailsEntity;
  
  const EnvelopeDetailsWidget(
      {super.key,
      required this.envelopeDataEntity,
      required this.status,
      this.envelopeRootDetailsEntity});
  _EnvelopeDetailsWidgetState createState() => _EnvelopeDetailsWidgetState();

}

class _EnvelopeDetailsWidgetState extends ConsumerState<EnvelopeDetailsWidget>{
  late CentralizedLocalStorageService _storageService;
String? regionUrl = '';
String? thumbNailUrl;
late Future<void> _initializationFuture;
  @override
  void initState(){
    super.initState();
    _storageService = CentralizedLocalStorageService();

    
       _initializationFuture = initializeData(widget.envelopeDataEntity);
  }

  Future<Widget> _buildThumbnail(WidgetRef ref) async {
    // if (thumbNailUrl == null ||
    //     thumbNailUrl!.isEmpty) {
    //   return Center(child: B4Medium(text: 'Preview unavailable'));
    // }

    final responseBase64Image =
        await ref.read(homePageProvider.notifier).getThumbnailImage(
              widget.envelopeDataEntity.documentId!,
            );

    return Image.memory(
      base64Decode(responseBase64Image),
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Center(child: B4Medium(text: 'Preview unavailable'));
      },
    );
  }

  Future<String> getRegionURL() async{
    
    final region = await _storageService.getData('selectedRegion');
    return region;

  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    return FutureBuilder<void>(
    future: _initializationFuture,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(color: AppColors.brandNeutral200),
          ),
        );
      }
    
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      color: Colors.transparent,
                      padding: const EdgeInsets.only(right: 16),
                      child: SvgPicture.asset(
                        AppIcons.leftArrowIcon,
                        width: 24,
                        height: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  H2Medium(
                      text: AppLocalizations.of(context)?.envelope_details ??
                          'Envelope details'),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                      Center(
                        child: Container(
                          margin: const EdgeInsets.only(
                              top: 8, left: 24, right: 24),
                          padding: const EdgeInsets.only(
                              top: 8.0, left: 24.0, right: 24.0),
                          color: AppColors.brandPrimary100, // Background color

                          child: Container(
                            width: double.maxFinite,
                            height: 216,
                            decoration: const BoxDecoration(
                              color: AppColors.white,
                            ),
                            child: FutureBuilder<Widget>(
                              future: _buildThumbnail(ref),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return const Center(
                                    child: CircularProgressIndicator(
                                        color: AppColors.brandNeutral200),
                                  );
                                }

                                if (snapshot.hasError) {
                                  return Center(
                                    child:
                                        B4Medium(text: 'Preview unavailable'),
                                  );
                                }

                                return snapshot.data ??
                                    Center(
                                      child:
                                          B4Medium(text: 'Preview unavailable'),
                                    );
                              },
                            ),
                          ),
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 16, vertical: 10),
                      child: H3Medium(text: widget.envelopeDataEntity.displayName!),
                    ),
                    // Pending viewer
                    if (widget.envelopeDataEntity.status ==
                        AppLocalizations.of(context)?.pending)
                      _commonRowWidget(
                          context,
                          widget.envelopeDataEntity.status!,
                          AppIcons.userIcon,
                          'By ${widget.envelopeDataEntity.initiatedBy} (${widget.envelopeRootDetailsEntity!.originatorId})'),
                    if (widget.envelopeDataEntity.status ==
                        AppLocalizations.of(context)?.pending)
                      _commonRowWidget(
                          context,
                          widget.envelopeDataEntity.status!,
                          AppIcons.calendarIcon,
                          formattedDate(widget.envelopeDataEntity.uploadTime)),
                    if (widget.envelopeDataEntity.status ==
                        AppLocalizations.of(context)?.pending)
                      _commonRowWidget(
                          context,
                          widget.envelopeDataEntity.status!,
                          AppIcons.clockIcon,
                          AppLocalizations.of(context)
                                  ?.awaiting_your_signature ??
                              'Awaiting your signature'),

                    if (widget.envelopeDataEntity.status ==
                        AppLocalizations.of(context)?.pending)
                      commonContainer(context),
                    // Cosign pending viewer
                    if (widget.envelopeDataEntity.status ==
                        AppLocalizations.of(context)?.cosign)
                      _commonRowWidget(
                          context,
                          widget.envelopeDataEntity.status!,
                          AppIcons.userIcon,
                          '${widget.envelopeDataEntity.initiatedBy ?? 'N/A'} (${widget.envelopeRootDetailsEntity!.originatorId})'),
                    if (widget.envelopeDataEntity.status ==
                        AppLocalizations.of(context)?.cosign)
                      _commonRowWidget(
                          context,
                          widget.envelopeDataEntity.status!,
                          AppIcons.calendarIcon,
                          formattedDate(widget.envelopeDataEntity.uploadTime)),
                    if (widget.envelopeDataEntity.status ==
                        AppLocalizations.of(context)?.cosign)
                      _commonRowWidget(
                          context,
                          widget.envelopeDataEntity.status!,
                          AppIcons.lastSignatureIcon,
                          'Last signed by ${widget.envelopeDataEntity.lasteSignedBy}'),
                    if (widget.envelopeDataEntity.status ==
                        AppLocalizations.of(context)?.cosign)
                      _commonRowWidget(
                          context,
                         widget. envelopeDataEntity.status!,
                          AppIcons.clockIcon,
                          'Waiting for signature from ${widget.envelopeRootDetailsEntity!.nextSignatoryName} ${widget.envelopeRootDetailsEntity!.nextSignatoryId}'),
                    if (widget.envelopeDataEntity.status ==
                        AppLocalizations.of(context)?.cosign)
                      commonContainer(context),

                    if (widget.envelopeDataEntity.status == '' &&
                        widget.status == AppLocalizations.of(context)?.drafts)
                      _commonRowWidget(context, widget.status, AppIcons.calendarIcon,
                          'Envelope in draft created on ${formattedDate(widget.envelopeDataEntity.uploadTime!)}'),

                    if (widget.envelopeDataEntity.status ==
                            AppLocalizations.of(context)?.completed_s ||
                        widget.envelopeDataEntity.status ==
                            AppLocalizations.of(context)?.completed)
                      _commonRowWidget(
                          context,
                          widget.envelopeDataEntity.status!,
                          AppIcons.userIcon,
                          '${widget.envelopeDataEntity.initiatedBy ?? 'N/A'} (${widget.envelopeRootDetailsEntity!.originatorId})'),
                    if (widget.envelopeDataEntity.status ==
                            AppLocalizations.of(context)?.completed_s ||
                        widget.envelopeDataEntity.status ==
                            AppLocalizations.of(context)?.completed)
                      _commonRowWidget(
                          context,
                          widget.envelopeDataEntity.status!,
                          AppIcons.calendarIcon,
                          formattedDate(widget.envelopeDataEntity.uploadTime)),
                    if (widget.envelopeDataEntity.status ==
                            AppLocalizations.of(context)?.completed_s ||
                        widget.envelopeDataEntity.status ==
                            AppLocalizations.of(context)?.completed)
                      _commonRowWidget(
                          context,
                         widget. envelopeDataEntity.status!,
                          AppIcons.clockIcon,
                          AppLocalizations.of(context)
                                  ?.all_participents_are_completed_their_sign_review ??
                              'All participants are completed their sign/review'),
                    if (widget.envelopeDataEntity.status ==
                            AppLocalizations.of(context)?.completed_s ||
                        widget.envelopeDataEntity.status ==
                            AppLocalizations.of(context)?.completed)
                      commonContainer(context),

                    if (widget.status == AppLocalizations.of(context)?.declined)
                      _commonRowWidget(context,widget. status, AppIcons.userIcon,
                          '${widget.envelopeDataEntity.initiatedBy == null ? authState.user!.name : widget.envelopeDataEntity.initiatedBy!} (${widget.envelopeRootDetailsEntity!.originatorId})'),
                    if (widget.status == AppLocalizations.of(context)?.declined)
                      _commonRowWidget(context, widget.status, AppIcons.calendarIcon,
                          formattedDate(widget.envelopeDataEntity.uploadTime)),
                    if (widget.status == AppLocalizations.of(context)?.declined)
                      _commonRowWidget(context, widget.status, AppIcons.clockIcon,
                          'Declined by ${widget.envelopeDataEntity.declinedBy == null ? 'N/A' : widget.envelopeDataEntity.declinedBy!} on ${formattedDate(widget.envelopeDataEntity.declinedDate)}'),
                    if (widget.status == AppLocalizations.of(context)?.declined)
                      RemarksBox(
                          remarks: widget.envelopeDataEntity.remarks == null
                              ? 'N/A'
                              : widget.envelopeDataEntity.remarks!,
                          status: widget.status),

                    if (widget.status == AppLocalizations.of(context)?.declined)
                      commonContainer(context),

                    if (widget.status == AppLocalizations.of(context)?.inactive)
                      _commonRowWidget(context, widget.status, AppIcons.userIcon,
                          '${widget.envelopeDataEntity.initiatedBy!} (${widget.envelopeRootDetailsEntity!.originatorId})'),
                    if (widget.status == AppLocalizations.of(context)?.inactive)
                      _commonRowWidget(context, widget.status, AppIcons.calendarIcon,
                          formattedDate(widget.envelopeDataEntity.uploadTime)),
                    if (widget.status == AppLocalizations.of(context)?.inactive)
                      _commonRowWidget(context, widget.status, AppIcons.clockIcon,
                          'Marked as inactivated by ${widget.envelopeDataEntity.initiatedBy} (${authState.user!.email}) on ${formatdifferentDate(widget.envelopeDataEntity.inactivedOn!)}'),
                    if (widget.status == AppLocalizations.of(context)?.inactive)
                      commonContainer(context),
                    if (widget.status == AppLocalizations.of(context)?.recalled)
                      _commonRowWidget(context, widget.status, AppIcons.userIcon,
                          '${widget.envelopeDataEntity.initiatedBy == null ? authState.user!.name : widget.envelopeDataEntity.initiatedBy!} (${widget.envelopeRootDetailsEntity!.originatorId})'),

                    if (widget.status == AppLocalizations.of(context)?.recalled)
                      _commonRowWidget(
                          context,
                          widget.status,
                          AppIcons.calendarIcon,
                          formattedDate(widget.envelopeDataEntity.uploadTime == null
                              ? ''
                              : widget.envelopeDataEntity.uploadTime!)),

                    if (widget.status == AppLocalizations.of(context)?.recalled)
                      _commonRowWidget(
                          context,
                          widget.envelopeDataEntity.status!,
                          AppIcons.clockIcon,
                          'Recalled by ${widget.envelopeDataEntity.initiatedBy == null ? authState.user!.name : widget.envelopeDataEntity.initiatedBy!} on ${widget.envelopeDataEntity.recalledDate}'),

                    if (widget.status == AppLocalizations.of(context)?.recalled)
                      RemarksBox(
                        remarks: widget.envelopeDataEntity.remarks == null
                            ? 'N/A'
                            : widget.envelopeDataEntity.remarks!,
                        status: widget.status,
                      ),

                    if (widget.status == AppLocalizations.of(context)?.recalled)
                      commonContainer(context),

                    const SizedBox(
                      height: 16,
                    ),

                    const SizedBox(
                      height: 8,
                    ),
                    if (widget.status != AppLocalizations.of(context)?.drafts)
                      CommonCardWidget(
                        title: AppLocalizations.of(context)?.comments ??
                            'Comments',
                        count: widget.envelopeRootDetailsEntity!.commentCount,
                        onTap: () {
                          if (widget.envelopeDataEntity.status ==
                                  AppLocalizations.of(context)?.pending ||
                              widget.envelopeDataEntity.status ==
                                  AppLocalizations.of(context)
                                      ?.co_sign_pending ||
                              widget.envelopeDataEntity.status == 'cosign' ||
                              widget.envelopeDataEntity.status == 'completed' ||
                              widget.envelopeDataEntity.status == 'Completed') {
                            ref.invalidate(commentsPageProvider);
                            ref.read(workflowIdProvider.notifier).state =
                                widget.envelopeDataEntity.workFlowId!;

                            ref.invalidate(otherActionsPageProvider);
                            openCustomBottomSheet(
                                context: context,
                                child: const CommentsHomePage());
                          }
                        },
                      ),
                    const SizedBox(
                      height: 8,
                    ),
                    CommonCardWidget(
                      title: AppLocalizations.of(context)?.attachments ??
                          'Attachments',
                      count: widget.envelopeRootDetailsEntity!.attachmentCount,
                      onTap: () {
                        if (widget.envelopeDataEntity.status ==
                                AppLocalizations.of(context)?.pending ||
                            widget.envelopeDataEntity.status ==
                                AppLocalizations.of(context)?.co_sign_pending ||
                            widget.envelopeDataEntity.status ==
                                AppLocalizations.of(context)?.cosign ||
                            widget.envelopeDataEntity.status ==
                                AppLocalizations.of(context)?.completed_s ||
                            widget.envelopeDataEntity.status ==
                                AppLocalizations.of(context)?.completed) {
                          ref
                              .read(otherActionsPageProvider.notifier)
                              .getAllAttachments(context,
                                  widget.envelopeDataEntity.workFlowId!, ref, false);
                        }
                      },
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: B4Medium(
                          text:
                              'Documents ${widget.envelopeRootDetailsEntity!.documents.length}'),
                    ),
                    ...widget.envelopeRootDetailsEntity!.documents!.map((item) {
                      return ListTile(
                        leading: SvgPicture.asset(AppIcons.documentIcon),
                        title: B3Medium(text: item.documentName!),
                        trailing: SvgPicture.asset(AppIcons.rightArrowIcon),
                        onTap: () {
                          if (widget.envelopeDataEntity.status ==
                              AppLocalizations.of(context)?.pending) {
                            context.pushNamed(
                              'DocumentSigningPage',
                              pathParameters: {
                                'workflowId':
                                    widget.envelopeDataEntity.workFlowId.toString()
                              },
                              queryParameters: {
                                'templateId':
                                    widget.envelopeDataEntity.templateId.toString(),
                              },
                            );
                          } else if (widget.envelopeDataEntity.status ==
                                  AppLocalizations.of(context)
                                      ?.co_sign_pending ||
                              widget.envelopeDataEntity.status ==
                                  AppLocalizations.of(context)?.cosign ||
                              widget.envelopeDataEntity.status ==
                                  AppLocalizations.of(context)?.completed_s ||
                              widget.envelopeDataEntity.status ==
                                  AppLocalizations.of(context)?.completed) {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) =>
                                    NormalDocumentViewerWidget(
                                        headerName:
                                            widget.envelopeDataEntity.displayName!,
                                        item: widget.envelopeDataEntity,
                                        workflowId:
                                            widget.envelopeDataEntity.workFlowId!,
                                        status: widget.status,
                                        response: null)));
                          }
                        },
                      );
                    }).toList(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
        ),
    
      );
    }
    );
  }

  Widget _commonRowWidget(
      BuildContext context, String status, String userIcon, String title) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 16, vertical: 6
      ),
      child: Row(
        children: [
          if (shouldShowIcon(context, status, title))
            SvgPicture.asset(
              userIcon,
              width: 20,
              height: 20,
              // ignore: deprecated_member_use
              color: AppColors.brandNeutral700,
            ),
            const SizedBox(width: 6,),
          if (shouldShowIcon(context, status, title))
            Expanded(
                child: B3Medium(
              text: title,
              color: AppColors.brandNeutral600,
            )),
          if (title.contains(
              AppLocalizations.of(context)?.declined_by ?? 'Declined by'))
            SvgPicture.asset(
              userIcon,
              width: 20,
              height: 20,
              color: AppColors.stateRed700,
            ),
          if (title.contains(
              AppLocalizations.of(context)?.recalled_by ?? 'Recalled by'))
            SvgPicture.asset(
              userIcon,
              width: 20,
              height: 20,
              color: AppColors.brandPrimary700,
            ),
          if (title.contains(
              AppLocalizations.of(context)?.declined_by ?? 'Declined by'))
            Expanded(
              child: B3Medium(
                text: title,
                color: AppColors.stateRed700,
              ),
            ),
          if (title.contains(
              AppLocalizations.of(context)?.recalled_by ?? 'Recalled by'))
            Expanded(
              child: B3Medium(
                text: title,
                color: AppColors.brandPrimary700,
              ),
            ),
          if (title.contains(
              AppLocalizations.of(context)?.inactived_by ?? 'inactived by'))
            SvgPicture.asset(
              userIcon,
              width: 20,
              height: 20,
              color: AppColors.stateRed700,
            ),
          if (title.contains(
              AppLocalizations.of(context)?.inactived_by ?? 'inactived by'))
            Expanded(
              child: B3Medium(
                text: title,
                color: AppColors.stateRed700,
              ),
            ),
        ],
      ),
    );
  }

  bool shouldShowIcon(BuildContext context, String status, String title) {
    return (status == AppLocalizations.of(context)?.pending ||
            status == 'Pending') ||
        status == AppLocalizations.of(context)?.cosign ||
        status == AppLocalizations.of(context)?.completed_s ||
        status == AppLocalizations.of(context)?.completed ||
        (status == AppLocalizations.of(context)?.declined &&
            !title.contains('Declined by')) ||
        (status == AppLocalizations.of(context)?.recalled &&
            !title.contains('Recalled by')) ||
        (status == AppLocalizations.of(context)?.inactive &&
            !title.contains('inactived by')) ||
        status == AppLocalizations.of(context)?.drafts;
  }

  Widget _commonWidget_1(String title, String? workflowtype) {
    return Padding(
      padding:
          const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          
             B3Bold(
              text: title,
              textAlign: TextAlign.start,
            ),
            
          
            B3Regular(text: workflowtype!),
        ],
      ),
    );
  }

  void showCosignPendingStatus() {}
  showCompletedStatus() {}
  showDeclinedStatus() {}
  showInactiveStatus() {
    // RemarksBox(remarks: envelopeDataEntity.remarks!, status: status);
  }
  showRecalledStatus() {}
  showDraftStatus() {}

  String formattedDate(String? uploadTime) {
    try {
      DateTime parsedDate =
          DateFormat('dd/MM/yyyy HH:mm:ss').parse(uploadTime!);
      String formattedDate =
          '${DateFormat('MMM d').format(parsedDate)} ${DateFormat('yyyy').format(parsedDate)} ${DateFormat('HH:mm:ss').format(parsedDate)}';
      return formattedDate;
    } catch (e) {
      return 'N/A';
    }
  }

  Widget commonContainer(BuildContext context) {
    return Container(
      color: AppColors.brandNeutral200,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (widget.envelopeDataEntity.envelopeNo != null)
            _commonWidget_1(
                AppLocalizations.of(context)?.envelope_no ?? 'Envelope no',
                widget.envelopeRootDetailsEntity!.documentNumber == ''
                    ? 'N/A'
                    : widget.envelopeRootDetailsEntity!.documentNumber),
          if (widget.envelopeDataEntity.referenceNo != null)
            _commonWidget_1(
                AppLocalizations.of(context)?.reference_no ?? 'Reference no',
                widget.envelopeRootDetailsEntity!.referenceNo ?? 'N/A'),
          _commonWidget_2(
              AppLocalizations.of(context)?.category ?? 'Category',
              widget.envelopeRootDetailsEntity!.category == ''
                  ? 'N/A'
                  : widget.envelopeRootDetailsEntity!.category),
        ],
      ),
    );
  }

  String formatdifferentDate(String inputDate) {
    try {
      DateTime parsedDate =
          DateFormat('MM/dd/yyyy HH:mm:ss a').parse(inputDate);
      String formattedDate =
          DateFormat('MMM d yyyy HH:mm:ss a').format(parsedDate);
      return formattedDate;
    } catch (e) {
      return '';
    }
  }
  
  Widget _commonWidget_2(String? title, String? description) {
     String splitDescription = description ?? '';
  if (splitDescription.length > 30) {
    splitDescription = '${splitDescription.substring(0, 30)}\n${splitDescription.substring(30)}';
  }

    return Padding(
      padding:
          const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 6),
      
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          
             B3Bold(
              text: title!,
              textAlign: TextAlign.start,
            ),
            
          
            B3Regular(text: splitDescription!, textAlign: TextAlign.start,),
        ],
      ),
    );

  }
  
  Future<void> initializeData(EnvelopeDataEntity entity) async {

    regionUrl = await getRegionURL();
    if(regionUrl != null && regionUrl!.isNotEmpty && (entity.thumbnailBase64==null || entity.thumbnailBase64!.isEmpty) ){
       thumbNailUrl = '${regionUrl!}/api/MobGetImage?documentId=${entity.documentId!}';
    }

  }
  
}
