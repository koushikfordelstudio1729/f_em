// signing_control_model.dart

import 'dart:math';

import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/commons/utils/position_utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_control_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/profile_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SigningControlModel {
  final int documentId;
  final int pageNo;
  final int mergedPages;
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

  const SigningControlModel({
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
    required this.mergedPages,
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

  factory SigningControlModel.fromJson(
      Map<String, dynamic> json, int mergedPage) {
    return SigningControlModel(
      documentId: json['DocumentID'] ?? 0,
      pageNo: json['PageNo'] ?? 0,
      controlId: json['ControlID'] ?? 0,
      assignedTo: json['AssignedTo'] ?? 0,
      placeHolder: json['PlaceHolder'],
      maxLength: json['MaxLength'] ?? 0,
      isMandatory: json['IsMandatory'] ?? 0,
      left: json['Left'] ?? 0,
      top: json['Top'] ?? 0,
      height: json['Height'] ?? 0,
      width: json['Width'] ?? 0,
      mergedPages: mergedPage,
      groupName: json['GroupName'],
      toolTip: json['ToolTip'],
      dataId: json['DataID'] ?? '',
      fontColor: json['FontColor'],
      isBold: json['IsBold'] ?? 0,
      isItalic: json['IsItalic'] ?? 0,
      isUnderLine: json['IsUnderLine'] ?? 0,
      signType: json['SignType'] ?? 0,
      signatureVisibility: json['SignatureVisibility'] ?? 0,
      dataControlId: json['DataControlID'] ?? '',
      selectedPage: json['SelectedPage'] ?? '',
      textAlign: json['TextAlign'],
      tagName: json['TagName'],
      includeInQRCode: json['IncludeInQRCode'] ?? 0,
      hybridQR: json['HybridQR'] ?? false,
      validationType: json['ValidationType'],
      multiLine: json['MultiLine'] ?? false,
      isRequestParam: json['IsRequestParam'] ?? false,
      requestParam: json['RequestParam'],
      profileName: json['ProfileName'],
      responseTags: json['ResponseTags'],
      requestTags: json['RequestTags'],
      apiConfigId: json['ApiConfigId'] ?? 0,
      pageNumbers: json['Pagenumbers'],
      page: json['Page'],
      certificateSettingId: json['CertificatesettingId']?.toString(),
      attachmentsId: json['AttachmentsId']?.toString(),
      configId: json['ConfigId'] ?? 0,
      signatureType: json['SignatureType'] ?? 0,
      isBulk: json['IsBulk'] ?? false,
      documentName: json['DocumentName'] ?? '',
      controlValue: json['ControlValue'],
      pfConfigId: json['PfConfigId'] ?? 0,
      subInfo: json['SubInfo'],
      addExceptionalUser: json['AddExceptionalUser'],
      assignedSubscriberId: json['AssignedSubscriberId'],
      documentOrder: json['DocumentOrder'] ?? 0,
      checkEmailNotify: json['CheckEmailNotify'],
      isExceptionalUser: json['IsExceptionalUser'] ?? false,
      allowDownloadDoc: json['AllowDownloadDoc'],
      checkAttachment: json['CheckAttachment'],
      checkComments: json['CheckComments'],
      isFilled: json['IsFilled'] ?? false,
      addAutomatedSigning: json['AddAutomatedSigning'],
      isBoxView: json['IsBoxView'] ?? false,
      boxViewValue: json['BoxViewvalue'] ?? 0,
      fontType: json['FontType'],
      fontSize: json['FontSize'] ?? 0,
      searchText: json['SearchText'],
      anchor: json['Anchor'],
      initialSearchText: json['InitialSearchText'],
      initialAnchor: json['InitialAnchor'],
      emateraiSearchText: json['EmateraiSearchtext'],
      emateraiAnchor: json['EmateraiaAnchor'],
      signerType: json['SignerType'] ?? 0,
    );
  }

  SigningControlEntity toControlEntity() {
    return SigningControlEntity(
      documentId: documentId,
      pageNo: pageNo,
      controlId: controlId,
      assignedTo: assignedTo,
      maxLength: maxLength,
      isMandatory: isMandatory,
      left: left,
      top: top,
      height: height,
      width: width,
      dataId: dataId,
      isBold: isBold,
      isItalic: isItalic,
      isUnderLine: isUnderLine,
      signType: signType,
      signatureVisibility: signatureVisibility,
      dataControlId: dataControlId,
      selectedPage: selectedPage,
      includeInQRCode: includeInQRCode,
      hybridQR: hybridQR,
      multiLine: multiLine,
      isRequestParam: isRequestParam,
      apiConfigId: apiConfigId,
      configId: configId,
      signatureType: signatureType,
      isBulk: isBulk,
      documentName: documentName,
      pfConfigId: pfConfigId,
      documentOrder: documentOrder,
      isExceptionalUser: isExceptionalUser,
      isFilled: isFilled,
      isBoxView: isBoxView,
      boxViewValue: boxViewValue,
      fontSize: fontSize,
      signerType: signerType,
      addAutomatedSigning: addAutomatedSigning,
      addExceptionalUser: addExceptionalUser,
      allowDownloadDoc: allowDownloadDoc,
      anchor: anchor,
      assignedSubscriberId: assignedSubscriberId,
      attachmentsId: attachmentsId,
      certificateSettingId: certificateSettingId,
      checkAttachment: checkAttachment,
      checkComments: checkComments,
      checkEmailNotify: checkEmailNotify,
      controlValue: controlValue,
      emateraiAnchor: emateraiAnchor,
      emateraiSearchText: emateraiSearchText,
      fontColor: fontColor,
      fontType: fontType,
      groupName: groupName,
      initialAnchor: initialAnchor,
      initialSearchText: initialSearchText,
      page: page,
      pageNumbers: pageNumbers,
      placeHolder: placeHolder,
      profileName: profileName,
      requestParam: requestParam,
      requestTags: requestTags,
      responseTags: responseTags,
      searchText: searchText,
      subInfo: subInfo,
      tagName: tagName,
      textAlign: textAlign,
      toolTip: toolTip,
      validationType: validationType,
    );
  }

  DraggableElementEntity toEntity({
    UserEntity? currentUser,
    required WidgetRef ref,
    required List<int> documentIds,
    required BuildContext context,
  }) {
    final pdfState = ref.read(pdfViewerProvider);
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
      containerWidth: safeContainerWidth,
    );
    final safePosition = Offset(
      max(0, uiCoords.position.dx),
      max(0, uiCoords.position.dy),
    );

    final safeSize = Size(
      max(1, uiCoords.size.width),
      max(1, uiCoords.size.height),
    );
    print('UI coordinates: $uiCoords');
    // documentId == 2833260;
    // Find document index based on documentId
    int? documentIndex = documentIds.indexWhere((docId) => docId == documentId);
    // int? documentIndex = documentIds.indexWhere((docId) => docId == 2833260);
    if (documentIndex == -1) documentIndex = null;

    print('documentId - $documentId documentIndex: $documentIndex');

    print(
        'controlId: $controlId , placeHolder: $placeHolder , type: ${PlaceholderTypeExtension.getControlType(controlId, placeHolder)}');

    // final participant = ParticipantEntity();

    return DraggableElementEntity(
      id: controlId.toString(),
      dataControlId: dataControlId,
      label: placeHolder ?? 'label',
      pageIndex: mergedPages == 0
          ? (pageNo == 0 ? pageNo : pageNo - 1)
          : (pageNo == mergedPages ? pageNo : mergedPages),
      // position: uiCoords.position,
      position: safePosition,
      // size: uiCoords.size,
      size: safeSize,
      participant: ParticipantEntity(
        email: currentUser?.email ?? '',
        name: currentUser?.name ?? '',
        subscriberId: int.tryParse(assignedSubscriberId ?? ''),
        profileDetailsEntity: ProfileDetailsEntity(
            subscriberId: assignedSubscriberId,
            address: currentUser?.profileDetailsEntity?.address,
            signatureType: currentUser?.profileDetailsEntity?.signatureType,
            adhocSignatureType:
                currentUser?.profileDetailsEntity?.adhocSignatureType,
            city: currentUser?.profileDetailsEntity?.city,
            contactNumber: currentUser?.profileDetailsEntity?.contactNumber,
            department: currentUser?.profileDetailsEntity?.department,
            designation: currentUser?.profileDetailsEntity?.designation,
            emailId: currentUser?.profileDetailsEntity?.emailId,
            endDate: currentUser?.profileDetailsEntity?.endDate,
            fullName: currentUser?.profileDetailsEntity?.fullName,
            state: currentUser?.profileDetailsEntity?.state,
            organization: currentUser?.profileDetailsEntity?.organization,
            zipCode: currentUser?.profileDetailsEntity?.zipCode,
            planName: currentUser?.profileDetailsEntity?.planName,
            subscribedOn: currentUser?.profileDetailsEntity?.subscribedOn,
            expiresOn: currentUser?.profileDetailsEntity?.expiresOn,
            noofUsers: currentUser?.profileDetailsEntity?.noofUsers,
            profileImage: currentUser?.profileDetailsEntity?.profileImage ?? '',
            country: currentUser?.profileDetailsEntity?.country,
            isCreateEnvelope:
                currentUser?.profileDetailsEntity?.isCreateEnvelope,
            isAdmin: currentUser?.profileDetailsEntity?.isAdmin,
            isEnvelope: currentUser?.profileDetailsEntity?.isEnvelope,
            walletAmmount: currentUser?.profileDetailsEntity?.walletAmmount,
            walletBalance: currentUser?.profileDetailsEntity?.walletBalance,
            parentId: currentUser?.profileDetailsEntity?.parentId),
      ),
      type: PlaceholderTypeExtension.getControlType(controlId, placeHolder),
      isMandetory: isMandatory == 1 ? true : false,
      isMultiline: multiLine,
      documentId: documentId,
      documentIndex: documentIndex,
      groupName: groupName,
    );
  }
}
