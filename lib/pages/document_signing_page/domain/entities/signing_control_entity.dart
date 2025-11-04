// signing_control_entity.dart

import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/position_utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_template_details_entity.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SigningControlEntity {
  final int documentId;
  final int pageNo;
  final int controlId;
  final int assignedTo;
  final String? placeHolder;
  final int maxLength;
  final int isMandatory;
  final int left;
  final int top;
  final int height;
  final int width;
  final String? groupName;
  final String? toolTip;
  final String dataId;
  final String? fontColor;
  final int isBold;
  final int isItalic;
  final int isUnderLine;
  final int signType;
  final int signatureVisibility;
  final String dataControlId;
  final String selectedPage;
  final String? textAlign;
  final String? tagName;
  final int includeInQRCode;
  final bool hybridQR;
  final String? validationType;
  final bool multiLine;
  final bool isRequestParam;
  final String? requestParam;
  final String? profileName;
  final String? responseTags;
  final String? requestTags;
  final int apiConfigId;
  final String? pageNumbers;
  final String? page;
  final String? certificateSettingId;
  final String? attachmentsId;
  final int configId;
  final int signatureType;
  final bool isBulk;
  final String documentName;
  final String? controlValue;
  final int pfConfigId;
  final String? subInfo;
  final String? addExceptionalUser;
  final String? assignedSubscriberId;
  final int documentOrder;
  final String? checkEmailNotify;
  final bool isExceptionalUser;
  final String? allowDownloadDoc;
  final String? checkAttachment;
  final String? checkComments;
  final bool isFilled;
  final String? addAutomatedSigning;
  final bool isBoxView;
  final int boxViewValue;
  final String? fontType;
  final int fontSize;
  final String? searchText;
  final String? anchor;
  final String? initialSearchText;
  final String? initialAnchor;
  final String? emateraiSearchText;
  final String? emateraiAnchor;
  final int signerType;

  const SigningControlEntity({
    required this.documentId,
    required this.pageNo,
    required this.controlId,
    required this.assignedTo,
    this.placeHolder,
    required this.maxLength,
    required this.isMandatory,
    required this.left,
    required this.top,
    required this.height,
    required this.width,
    this.groupName,
    this.toolTip,
    required this.dataId,
    this.fontColor,
    required this.isBold,
    required this.isItalic,
    required this.isUnderLine,
    required this.signType,
    required this.signatureVisibility,
    required this.dataControlId,
    required this.selectedPage,
    this.textAlign,
    this.tagName,
    required this.includeInQRCode,
    required this.hybridQR,
    this.validationType,
    required this.multiLine,
    required this.isRequestParam,
    this.requestParam,
    this.profileName,
    this.responseTags,
    this.requestTags,
    required this.apiConfigId,
    this.pageNumbers,
    this.page,
    this.certificateSettingId,
    this.attachmentsId,
    required this.configId,
    required this.signatureType,
    required this.isBulk,
    required this.documentName,
    this.controlValue,
    required this.pfConfigId,
    this.subInfo,
    this.addExceptionalUser,
    this.assignedSubscriberId,
    required this.documentOrder,
    this.checkEmailNotify,
    required this.isExceptionalUser,
    this.allowDownloadDoc,
    this.checkAttachment,
    this.checkComments,
    required this.isFilled,
    this.addAutomatedSigning,
    required this.isBoxView,
    required this.boxViewValue,
    this.fontType,
    required this.fontSize,
    this.searchText,
    this.anchor,
    this.initialSearchText,
    this.initialAnchor,
    this.emateraiSearchText,
    this.emateraiAnchor,
    required this.signerType,
  });

  copyWith({
    int? documentId,
    int? pageNo,
    int? controlId,
    int? assignedTo,
    String? placeHolder,
    int? maxLength,
    int? isMandatory,
    int? left,
    int? top,
    int? height,
    int? width,
    String? groupName,
    String? toolTip,
    String? dataId,
    String? fontColor,
    int? isBold,
    int? isItalic,
    int? isUnderLine,
    int? signType,
    int? signatureVisibility,
    String? dataControlId,
    String? selectedPage,
    String? textAlign,
    String? tagName,
    int? includeInQRCode,
    bool? hybridQR,
    String? validationType,
    bool? multiLine,
    bool? isRequestParam,
    String? requestParam,
    String? profileName,
    String? responseTags,
    String? requestTags,
    int? apiConfigId,
    String? pageNumbers,
    String? page,
    String? certificateSettingId,
    String? attachmentsId,
    int? configId,
    int? signatureType,
    bool? isBulk,
    String? documentName,
    String? controlValue,
    int? pfConfigId,
    String? subInfo,
    String? addExceptionalUser,
    String? assignedSubscriberId,
    int? documentOrder,
    String? checkEmailNotify,
    bool? isExceptionalUser,
    String? allowDownloadDoc,
    String? checkAttachment,
    String? checkComments,
    bool? isFilled,
    String? addAutomatedSigning,
    bool? isBoxView,
    int? boxViewValue,
    String? fontType,
    int? fontSize,
    String? searchText,
    String? anchor,
    String? initialSearchText,
    String? initialAnchor,
    String? emateraiSearchText,
    String? emateraiAnchor,
    int? signerType,
  }) {
    return SigningControlEntity(
      documentId: documentId ?? this.documentId,
      pageNo: pageNo ?? this.pageNo,
      controlId: controlId ?? this.controlId,
      assignedTo: assignedTo ?? this.assignedTo,
      placeHolder: placeHolder ?? this.placeHolder,
      maxLength: maxLength ?? this.maxLength,
      isMandatory: isMandatory ?? this.isMandatory,
      left: left ?? this.left,
      top: top ?? this.top,
      height: height ?? this.height,
      width: width ?? this.width,
      groupName: groupName ?? this.groupName,
      toolTip: toolTip ?? this.toolTip,
      dataId: dataId ?? this.dataId,
      fontColor: fontColor ?? this.fontColor,
      isBold: isBold ?? this.isBold,
      isItalic: isItalic ?? this.isItalic,
      isUnderLine: isUnderLine ?? this.isUnderLine,
      signType: signType ?? this.signType,
      signatureVisibility: signatureVisibility ?? this.signatureVisibility,
      dataControlId: dataControlId ?? this.dataControlId,
      selectedPage: selectedPage ?? this.selectedPage,
      textAlign: textAlign ?? this.textAlign,
      tagName: tagName ?? this.tagName,
      includeInQRCode: includeInQRCode ?? this.includeInQRCode,
      hybridQR: hybridQR ?? this.hybridQR,
      validationType: validationType ?? this.validationType,
      multiLine: multiLine ?? this.multiLine,
      isRequestParam: isRequestParam ?? this.isRequestParam,
      requestParam: requestParam ?? this.requestParam,
      profileName: profileName ?? this.profileName,
      responseTags: responseTags ?? this.responseTags,
      requestTags: requestTags ?? this.requestTags,
      apiConfigId: apiConfigId ?? this.apiConfigId,
      pageNumbers: pageNumbers ?? this.pageNumbers,
      page: page ?? this.page,
      certificateSettingId: certificateSettingId ?? this.certificateSettingId,
      attachmentsId: attachmentsId ?? this.attachmentsId,
      configId: configId ?? this.configId,
      signatureType: signatureType ?? this.signatureType,
      isBulk: isBulk ?? this.isBulk,
      documentName: documentName ?? this.documentName,
      controlValue: controlValue ?? this.controlValue,
      pfConfigId: pfConfigId ?? this.pfConfigId,
      subInfo: subInfo ?? this.subInfo,
      addExceptionalUser: addExceptionalUser ?? this.addExceptionalUser,
      assignedSubscriberId: assignedSubscriberId ?? this.assignedSubscriberId,
      documentOrder: documentOrder ?? this.documentOrder,
      checkEmailNotify: checkEmailNotify ?? this.checkEmailNotify,
      isExceptionalUser: isExceptionalUser ?? this.isExceptionalUser,
      allowDownloadDoc: allowDownloadDoc ?? this.allowDownloadDoc,
      checkAttachment: checkAttachment ?? this.checkAttachment,
      checkComments: checkComments ?? this.checkComments,
      isFilled: isFilled ?? this.isFilled,
      addAutomatedSigning: addAutomatedSigning ?? this.addAutomatedSigning,
      isBoxView: isBoxView ?? this.isBoxView,
      boxViewValue: boxViewValue ?? this.boxViewValue,
      fontType: fontType ?? this.fontType,
      fontSize: fontSize ?? this.fontSize,
      searchText: searchText ?? this.searchText,
      anchor: anchor ?? this.anchor,
      initialSearchText: initialSearchText ?? this.initialSearchText,
      initialAnchor: initialAnchor ?? this.initialAnchor,
      emateraiSearchText: emateraiSearchText ?? this.emateraiSearchText,
      emateraiAnchor: emateraiAnchor ?? this.emateraiAnchor,
      signerType: signerType ?? this.signerType,
    );
  }

  @override
  String toString() {
    return ' SigningControlEntity(datacontrolId: $dataControlId, controlId: $controlId)';
  }

  DraggableElementEntity toEntity({
    required ParticipantEntity participant,
    required WidgetRef ref,
    required List<FlexiFormTemplateDetailsEntity> templateDetails,
    required BuildContext context,
  }) {
    print(
        'Inside DraggableElementEntity toEntity - ParticipantEntity - $participant');
    final pdfState = ref.read(pdfViewerProvider);
    print('Container width - ${pdfState.containerWidth}');
    final safeContainerWidth =
        pdfState.containerWidth >= MediaQuery.of(context).size.width
            ? pdfState.containerWidth
            : MediaQuery.of(context).size.width;
    final uiCoords = PositionUtils.apiToUiCoordinates(
      apiCoordinates: ApiCoordinates(
        top: top,
        left: left,
        width: width,
        height: height,
      ),
      originalPageSize: PositionUtils.defaultPageSize,

      // containerWidth: pdfState.containerWidth,      //we need the container width at the first loading
      containerWidth: safeContainerWidth,
    );

    // Find document index based on documentId
    int? documentIndex =
        templateDetails.indexWhere((doc) => doc.documentId == documentId);
    if (documentIndex == -1) documentIndex = null;

    return DraggableElementEntity(
      id: controlId.toString(),
      dataControlId: dataControlId,
      label: placeHolder ?? 'label',
      pageIndex: pageNo - 1,
      position: uiCoords.position,
      size: uiCoords.size,
      participant: participant,
      type: PlaceholderTypeExtension.getControlType(controlId, placeHolder),
      isMandetory: isMandatory == 1 ? true : false,
      isMultiline: multiLine,
      documentId: documentId,
      documentIndex: documentIndex,
      groupName: groupName,
      fontColor: fontColor,
      fontSize: fontSize,
      isHybridQr: hybridQR,
      maxLength: maxLength,
      isBold: isBold == 1 ? true : false,
      isItalic: isItalic == 1 ? true : false,
      isInvisible: signatureVisibility == 1 ? false : true,
      toolTip: toolTip,
    );
  }
}
