import 'dart:convert';
import 'dart:io';

import 'package:em_signer_flutter/commons/components/pdf_viewer/app/views/pdf_viewer_from_base64_new.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/commons/presenters/providers/local_storage_provider.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/document_viewer_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/document_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/attachment_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/document_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/constants/app_icons.dart';
import '../../../../../../commons/data/models/user_model.dart';
import '../../../../../../commons/utils/open_custom_bottom_sheet.dart';
import '../../../../../../commons/utils/services/centralized_local_storage_service.dart';
import '../../../../domain/entities/envelope_data_entity.dart';

class NormalDocumentViewerWidget extends ConsumerStatefulWidget {
  final String? status;
  final List<IndividulEntity>? response;
  final int workflowId;
  final String headerName;
  final EnvelopeDataEntity? item;
  final IndividualAttachmentEntity? attachment;

  const NormalDocumentViewerWidget({
    super.key,
    required this.headerName,
    required this.item,
    required this.workflowId,
    required this.status,
    this.response,
    this.attachment,
  });

  @override
  ConsumerState<NormalDocumentViewerWidget> createState() =>
      _NormalDocumentWidgetState();
}

class _NormalDocumentWidgetState
    extends ConsumerState<NormalDocumentViewerWidget> {
  final List<String> _localFilePaths = [];
  bool _isLoading = true;
  late final PageController _pageController;
  int _currentPage = 0;

  final List<PDFViewController?> _pdfControllers = [];
  late State documentDetailsState;
  late CentralizedLocalStorageService localStorageService;

  final ValueNotifier<bool> _scrollEnabled = ValueNotifier(true);
  int _pointerCount = 0;

  void _handlePointerDown(PointerDownEvent event) {
    _pointerCount++;
    if (_pointerCount >= 2) {
      _scrollEnabled.value = false;
    }
  }

  void _handlePointerUp(PointerUpEvent event) {
    _pointerCount = (_pointerCount - 1).clamp(0, double.infinity).toInt();
    if (_pointerCount < 2) {
      _scrollEnabled.value = true;
    }
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    Future.microtask(() => _initializeData());
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadPdfs(List<IndividulEntity> entities) async {
    try {
      final directory = await getTemporaryDirectory();
      await _processPdfDocuments(directory, entities);
      setState(() => _isLoading = false);
    } catch (e) {
      print('Error loading PDFs: $e');
      setState(() => _isLoading = false);
      _showDialog('Error', 'Could not load PDF documents');
    }
  }

  Future<void> _processPdfDocuments(
      Directory directory, List<IndividulEntity> entities) async {
    try {
      if (entities.isNotEmpty) {
        await Future.forEach(entities, (doc) async {
          if (doc.base64FileData != null && doc.base64FileData.isNotEmpty) {
            await _savePdfFile(directory, doc.base64FileData);
          }
        });
      } else if (widget.attachment != null) {
        await _savePdfFile(directory, widget.attachment!.base64FileData!);
      }
    } catch (e) {
      print('Error processing PDF documents: $e');
      if (mounted) {
        _showDialog('Error', 'Failed to process PDF documents');
      }
    }
  }

  Future<void> _savePdfFile(Directory directory, String base64Content) async {
    final bytes = base64Decode(base64Content);
    final filename =
        'document_${DateTime.now().millisecondsSinceEpoch}_${_localFilePaths.length}.pdf';
    final file = File('${directory.path}/$filename');
    await file.writeAsBytes(bytes);
    _localFilePaths.add(file.path);
  }

  void _showDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context)!.okay ?? 'Okay'),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentListView() {
    return ListView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      itemCount: ref
          .read(documentDetailsProvider(widget.workflowId.toString()))
          .entity!
          .response
          .length,
      itemBuilder: (context, index) => _buildDocumentListItem(index),
    );
  }

  Widget _buildDocumentListItem(int index) {
    final documentName = ref
        .read(documentDetailsProvider(widget.workflowId.toString()))
        .entity!
        .response[index]
        .documentName;

    return InkWell(
      onTap: () {
        _pageController.jumpToPage(index);
        Navigator.pop(context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            SvgPicture.asset(
              AppIcons.draftIcon,
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                Color.fromRGBO(0, 61, 208, 1),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _currentPage == index
                  ? H4Bold(
                      text: documentName,
                      color: AppColors.brandPrimary600,
                      overflow: TextOverflow.ellipsis,
                    )
                  : H4Medium(
                      text: documentName,
                      color: AppColors.brandPrimary700,
                      overflow: TextOverflow.ellipsis,
                    ),
            ),
            if (_currentPage == index)
              SvgPicture.asset(
                AppIcons.checkIcon,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandPrimary600,
                  BlendMode.srcIn,
                ),
                width: 20,
                height: 20,
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final documentDetailsState =
        ref.watch(documentDetailsProvider(widget.workflowId.toString()));
    final authState = ref.watch(authProvider);

    // Initialize PDF loading when data is available
    if (documentDetailsState.entity != null &&
        documentDetailsState.entity!.isSuccess == true &&
        _isLoading) {
      _loadPdfs(documentDetailsState.entity!.response);
    }

    // Show loader while either the data is loading or PDFs are being processed
    if (documentDetailsState.isLoading == true || _isLoading) {
      return const Scaffold(
        body: Center(
          child: BackdropLoader(),
        ),
      );
    }
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    return Scaffold(
      body: SafeArea(
        child: Listener(
          onPointerDown: _handlePointerDown,
          onPointerUp: _handlePointerUp,
          child: Column(
            children: [
              const SizedBox(height: 12),
              _buildHeader(context),
              if (widget.status != AppLocalizations.of(context)!.attachment)
                _buildDocumentSelector(),
              _buildPDFViewer(ref),
              // _buildPDFViewer(ref),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    localStorageService = ref.watch(localStorageServiceProvider);

    final homePageState = ref.watch(authProvider);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            child: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.only(right: 16, left: 16),
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 24,
                height: 24,
              ),
            ),
            onTap: () => Navigator.pop(context),
          ),
          Expanded(
            child: H3Medium(
              text: widget.headerName,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          _buildActionButton(homePageState.user!, context),
        ],
      ),
    );
  }

  Widget _buildActionButton(UserEntity? userEntity, BuildContext context) {
    final documentDetailsState =
        ref.watch(documentDetailsProvider(widget.workflowId.toString()));
    return GestureDetector(
      onTap: () {
        bool isOriginatorForAttachment = false;
        if (widget.status == AppLocalizations.of(context)!.attachment) {
          isOriginatorForAttachment = userEntity!.subscriberId.toString() ==
              widget.attachment!.uploadedBy.toString();
        }
        // Different bottom sheets are shown based on the status
        if (widget.status == AppLocalizations.of(context)!.completed ||
            widget.item!.status == AppLocalizations.of(context)!.completed) {
          openCustomBottomSheet(
            context: context,
            child: DocumentActionSheet(
              isInside: true,
              documentName: widget.headerName,
              workFlowId: widget.workflowId,
              isRecallNeeded: false,
              isMarkAsInactive: false,
              isSigningOrder: true,
              isSendRemainder: false,
              isLinkenvelope: true,
              isCertificate: true,
              documentId: documentDetailsState.entity!.response[0].documentId,
              isvalidationReport: true,
              isComment: true,
              isInitiate: false,
              isDownload: true,
              isShare: true,
              isRemarks: false,
              isDelete: false,
              entity: widget.item!,
              status: widget.status!,
              fileData: '',
              isDecline: false,
              isAttachment: true,
              isDocumentLog: true,
            ),
          );
        } else if (widget.item!.status ==
            AppLocalizations.of(context)!.pending_c) {
          openCustomBottomSheet(
            context: context,
            child: DocumentActionSheet(
              isInside: true,
              documentName: widget.headerName,
              workFlowId: widget.workflowId,
              // Only show recall and inactive options if user is the originator
              isRecallNeeded: userEntity!.subscriberId.toString() ==
                      widget.item!.originatorId.toString()
                  ? true
                  : false,
              isMarkAsInactive: userEntity.subscriberId.toString() ==
                      widget.item!.originatorId.toString()
                  ? true
                  : false,
              isSigningOrder: true,
              isSendRemainder: true,
              isLinkenvelope: false,
              isCertificate: false,
              documentId: documentDetailsState.entity!.response[0].documentId,
              isvalidationReport: false,
              isComment: true,
              isInitiate: false,
              isDownload: true,
              isShare: true,
              isRemarks: false,
              isDelete: false,
              entity: widget.item!,
              status: widget.status!,
              fileData: '',
              isDecline: false,
              isAttachment: false,
              isDocumentLog: true,
            ),
          );
        } else if (widget.status ==
                AppLocalizations.of(context)!.co_sign_pending ||
            widget.item!.status == AppLocalizations.of(context)!.cosign) {
          openCustomBottomSheet(
            context: context,
            child: DocumentActionSheet(
              isInside: true,
              documentName: widget.headerName,
              workFlowId: widget.workflowId,
              // Only show recall and inactive options if user is the originator
              isRecallNeeded: userEntity!.subscriberId.toString() ==
                      widget.item!.originatorId.toString()
                  ? true
                  : false,
              isMarkAsInactive: userEntity.subscriberId.toString() ==
                      widget.item!.originatorId.toString()
                  ? true
                  : false,
              isSigningOrder: true,
              isSendRemainder: true,
              isLinkenvelope: false,
              isCertificate: false,
              documentId: documentDetailsState.entity!.response[0].documentId,
              isvalidationReport: false,
              isComment: true,
              isInitiate: false,
              isDownload: true,
              isShare: true,
              isRemarks: false,
              isDelete: false,
              entity: widget.item!,
              status: widget.status!,
              fileData: '',
              isDecline: false,
              isAttachment: false,
              isDocumentLog: true,
            ),
          );
        }
      },
      child: SvgPicture.asset(
        AppIcons.threeDotsIcon,
        width: 24,
        height: 24,
        alignment: Alignment.bottomRight,
      ),
    );
  }

  Widget _buildDocumentSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: GestureDetector(
        onTap: () {
          openCustomBottomSheet(
            context: context,
            child: _buildDocumentListView(),
          );
        },
        child: Row(
          children: [
            Expanded(
              child: B3Medium(
                text: ref
                    .read(documentDetailsProvider(widget.workflowId.toString()))
                    .entity!
                    .response[_currentPage]
                    .documentName,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            _buildPageIndicator(),
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 6),
          decoration: BoxDecoration(
            color: AppColors.brandPrimary50,
            borderRadius: BorderRadius.circular(4),
          ),
          child: B4Medium(
            text: '${_currentPage + 1}/${_localFilePaths.length}',
            color: AppColors.brandPrimary700,
          ),
        ),
        const SizedBox(width: 4),
        SvgPicture.asset(
          AppIcons.downArrowIcon,
          width: 20,
          height: 20,
        ),
      ],
    );
  }

  Widget _buildPDFViewer(WidgetRef ref) {
    final documentDetailsState =
        ref.watch(documentDetailsProvider(widget.workflowId.toString()));

    return Expanded(
      child: InteractiveViewer(
        minScale: 0.5,
        maxScale: 5.0,
        onInteractionStart: (ScaleStartDetails details) {
          _scrollEnabled.value = false;
        },
        onInteractionEnd: (ScaleEndDetails details) {
          if (_pointerCount < 2) {
            _scrollEnabled.value = true;
          }
        },
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: PdfViewerFromBase64New(
            base64Strings: documentDetailsState.entity!.response
                .map((e) => e.base64FileData)
                .toList(),
            scrollEnabled: _scrollEnabled,
          ),
        ),
      ),
    );
  }

  // Widget _buildPDFViewer() {
  //   if (_localFilePaths.isEmpty) {
  //     return const Center(child: Text('No documents available'));
  //   }
  //   return Expanded(
  //     child: PageView.builder(
  //       controller: _pageController,
  //       itemCount: _localFilePaths.length,
  //       onPageChanged: (index) => setState(() => _currentPage = index),
  //       itemBuilder: (context, index) => _buildPDFView(index),
  //     ),
  //   );
  // }

  // Widget _buildPDFView(int index) {
  //   return PDFView(
  //     filePath: _localFilePaths[index],
  //     enableSwipe: true,
  //     swipeHorizontal: false,
  //     autoSpacing: true,
  //     pageFling: true,
  //     onRender: (pages) {
  //       print('Document rendered with $pages');
  //     },
  //     onViewCreated: (PDFViewController controller) {
  //       while (_pdfControllers.length <= index) {
  //         _pdfControllers.add(controller);
  //       }
  //       _pdfControllers[index] = controller;
  //     },
  //     onError: (error) => print('Error: $error'),
  //     onPageError: (page, error) => print('Page error: $error'),
  //   );
  // }

  Future<void> _initializeData() async {
    if (!mounted) return;

    final viewModel = ref
        .read(documentDetailsProvider(widget.workflowId.toString()).notifier);

    await viewModel.getDocumentDetails(
      context,
      widget.workflowId,
      widget.status!,
    );
  }

  Future<UserModel> getLocalStorageData() async {
    final localUserJson = await localStorageService.getData('user_profile');
    UserModel userEntity = UserModel.fromJson(localUserJson);

    return userEntity;
  }
}
