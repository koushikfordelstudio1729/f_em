import 'dart:convert';
import 'dart:io';

import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/document_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../../../commons/components/text/app/views/custom_text_library.dart';
import '../../../../../../commons/constants/app_icons.dart';
import '../../../../../../commons/utils/open_custom_bottom_sheet.dart';
import '../../../../../../commons/utils/services/auth_notifier.dart';
import '../../../../../../commons/utils/services/centralized_local_storage_service.dart';
import '../../../../domain/entities/attachment_entity.dart';
import '../../../../domain/entities/drafts_details_entity.dart';
import '../../../../domain/entities/envelope_data_entity.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class NormalDraftViewerWidget extends ConsumerStatefulWidget {
  final String? headerName;
  final String? status;
  final EnvelopeDataEntity? item;
  final DraftsEntity? draftsResponse;
  final IndividualAttachmentEntity? attachment;

  NormalDraftViewerWidget(
      {super.key,
      required this.headerName,
      required this.status,
      required this.item,
      required this.draftsResponse,
      required this.attachment});

  @override
  _NormalDraftWidgetState createState() => _NormalDraftWidgetState();
}

class _NormalDraftWidgetState extends ConsumerState<NormalDraftViewerWidget> {
  final List<String> _localFilePaths = [];
  bool _isLoading = true;
  late final PageController _pageController;
  int _currentPage = 0;
  late final List<PDFViewController?> _pdfControllers = [];
  late State documentDetailsState;
  late CentralizedLocalStorageService localStorageService;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    if (widget.draftsResponse != null) {
      _loadDraftPdf(widget.draftsResponse!);
    } else if (widget.status == 'Attachment') {
      _loadAttachmentPdf(widget.attachment!);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadDraftPdf(DraftsEntity entity) async {
    try {
      final directory = await getTemporaryDirectory();
      if (entity.base64FileData != null) {
        await _savePdfFile(directory, entity.base64FileData!);
        setState(() => _isLoading = false);
      }
    } catch (e) {
      print('Error loading draft PDF: $e');
      setState(() => _isLoading = false);
      _showDialog('Error', 'Could not load draft PDF document');
    }
  }

  Future<void> _loadAttachmentPdf(IndividualAttachmentEntity entity) async {
    try {
      final directory = await getTemporaryDirectory();
      if (entity.base64FileData != null) {
        await _savePdfFile(directory, entity.base64FileData!);
        setState(() => _isLoading = false);
      }
    } catch (e) {
      print('Error loading attachment PDF: $e');
      setState(() {
        _isLoading = false;
      });
      _showDialog('Error', 'Could not load attachment PDF document');
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    return Scaffold(
        body: SafeArea(
            child: Column(
      children: [
        const SizedBox(height: 12),
        _buildHeader(),
        _buildPDFViewer(),
      ],
    )));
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

  Widget _buildHeader() {
    final homePageState = ref.watch(authProvider);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            child: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.only(right: 16, bottom: 16),
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 24,
                height: 24,
              ),
            ),
            onTap: () => Navigator.pop(context),
          ),
          H3Medium(text: widget.headerName!),
          const Spacer(),
          _buildActionButton(homePageState.user!),
        ],
      ),
    );
  }

  Widget _buildActionButton(UserEntity? userEntity) {
    return GestureDetector(
      onTap: () {
        bool isOriginatorForAttachment = false;
        if (widget.status == AppLocalizations.of(context)!.attachment) {
          isOriginatorForAttachment = userEntity!.subscriberId.toString() ==
              widget.attachment!.uploadedBy.toString();
        }
        // Different bottom sheets are shown based on the status
        if (widget.status == AppLocalizations.of(context)!.attachment) {
          openCustomBottomSheet(
            context: context,
            child: DocumentActionSheet(
              isInside: true,
              documentName: widget.headerName!,
              workFlowId: 0,
              isRecallNeeded: false,
              isMarkAsInactive: false,
              isSigningOrder: false,
              isSendRemainder: false,
              isLinkenvelope: false,
              isCertificate: false,
              documentId: 0,
              isvalidationReport: false,
              isComment: false,
              isInitiate: false,
              isDownload: false,
              isShare: false,
              isRemarks: false,
              isDelete: isOriginatorForAttachment,
              entity: null,
              status: widget.status!,
              fileData: '',
              isDecline: false,
              attachmentEntity: widget.attachment,
              isAttachment: true,
              isAttachmentDownload: true,
            ),
          );
        }
      },
      child: SvgPicture.asset(
        AppIcons.threeDotsIcon,
        width: 32,
        height: 32,
        alignment: Alignment.bottomRight,
      ),
    );
  }

  Widget _buildPDFViewer() {
    return Expanded(
      child: PageView.builder(
        controller: _pageController,
        itemCount: _localFilePaths.length,
        onPageChanged: (index) => setState(() => _currentPage = index),
        itemBuilder: (context, index) => _buildPDFView(index),
      ),
    );
  }

  Widget _buildPDFView(int index) {
    return PDFView(
      filePath: _localFilePaths[index],
      enableSwipe: true,
      swipeHorizontal: false,
      autoSpacing: true,
      pageFling: true,
      pageSnap: false,
      defaultPage: 0,
      onViewCreated: (PDFViewController controller) {
        if (index >= _pdfControllers.length) {
          _pdfControllers.add(controller);
        } else {
          _pdfControllers[index] = controller;
        }
      },
      onError: (error) => print('Error: $error'),
      onPageError: (page, error) => print('Page error: $error'),
    );
  }
}
