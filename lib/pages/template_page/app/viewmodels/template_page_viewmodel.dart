import 'dart:convert';
import 'dart:io';

import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/signature_type_bottomsheet_widget.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/v2_signature_widgets/aadhar_webview.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/v3_signature_widgets/v3_otp_bottomsheet.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/usecases/get_sign_status_for_v2_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/document_upload_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/optional_settings_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/document_upload_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope_details_form/domain/usecases/check_reference_no_exists_usecase.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/domain/entities/pdf_page_data.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/add_initials_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/numeric_textbox_form_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/textbox_form_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/upload_image_widget.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/data/models/control_info_dto.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/participant_color_handler.dart';
import 'package:em_signer_flutter/commons/utils/position_utils.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/commons/utils/services/location_service.dart';
import 'package:em_signer_flutter/commons/utils/services/notification_service.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/usecases/get_all_signers_usecase.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/draggable_signing_placeholder_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/envelope_initiation_confirm_bottomsheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/signing_cta_bottomsheet_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';
import 'package:em_signer_flutter/pages/template_page/app/viewmodels/form_template_flow_state.dart';
import 'package:em_signer_flutter/pages/template_page/app/viewmodels/template_initiation_form_state.dart';
import 'package:em_signer_flutter/pages/template_page/app/viewmodels/template_page_state.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/form_template_widgets/form_template_initiation_page.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/initiation_botomsheet_widget.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/template_assign_participants_widget.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_optional_setting/template_optional_setting.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_preview_widgets/template_preview_page.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/initiate_flexiform_template_dto.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/initiate_form_template_dto.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/signatory.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_control_details_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_folder_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/usecases/get_flexiform_template_controls_by_id_usecase.dart';
import 'package:em_signer_flutter/pages/template_page/domain/usecases/get_flexiform_template_details_by_id_usecase.dart';
import 'package:em_signer_flutter/pages/template_page/domain/usecases/get_templates_usecase.dart';
import 'package:em_signer_flutter/pages/template_page/domain/usecases/initiate_flexiform_template_usecase.dart';
import 'package:em_signer_flutter/pages/template_page/domain/usecases/initiate_form_template_usecase.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TemplatePageViewModel extends StateNotifier<TemplatePageState>
    with ResettableNotifier<TemplatePageState> {
  final GetTemplatesUseCase _getTemplatesUseCase;
  final GetAllSignersUsecase _getAllSignersUseCase;
  final GetFlexiformTemplateDetailsByIdUsecase _getFlexiformTemplateDetailsById;
  final GetFlexiformTemplateControlsByIdUsecase
      _getFlexiformTemplateControlsById;
  final Utils _utils = Utils();
  final InitiateFlexiformTemplateUsecase _initiateFlexiformTemplateUsecase;
  final InitiateFormTemplateUsecase _initiateFormTemplateUsecase;
  final LocationService _locationService;
  final NotificationService _notificationService;
  final DocumentUploadUsecase _documentUploadUsecase;
  final CheckReferenceNoExistsUsecase _checkRefernceNumberUsecase;
  final GetSignStatusForV2Usecase _getSignStatusForV2Usecase;

  @override
  void reset() {
    state = TemplatePageState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void resetTemplateDetails() {
    state = state.copyWith(
      templateInitiationFormState: const TemplateInitiationFormState(),
      formTemplateFlowState: const FormTemplateFlowState(),
      selectedParticipants: const [],
      signatoryCount: 0,
      requiredParticipants: 0,
      allParticipants: const [],
      filteredParticipants: const [],
      progressMap: {},
      currentTemplateDocIndex: 0,
      currentPageIndex: 0,
      templateDetails: [],
      flexiFormControlDetails: {},
      controls: [],
    );
  }

  // void resetTemplateDetailsForFlexiForm() {
  //   state = state.copyWith(
  //     templateInitiationFormState: const TemplateInitiationFormState(),
  //     selectedParticipants: const [],
  //     signatoryCount: 0,
  //     requiredParticipants: 0,
  //     allParticipants: const [],
  //     filteredParticipants: const [],
  //     progressMap: null,
  //     currentTemplateDocIndex: 0,
  //     currentPageIndex: 0,
  //     templateDetails: [],
  //     flexiFormControlDetails: null,
  //     controls: [],
  //   );
  // }

  TemplatePageViewModel(
    this._getTemplatesUseCase,
    this._getFlexiformTemplateDetailsById,
    this._getFlexiformTemplateControlsById,
    this._getAllSignersUseCase,
    this._initiateFlexiformTemplateUsecase,
    this._locationService,
    this._notificationService,
    this._documentUploadUsecase,
    this._initiateFormTemplateUsecase,
    this._checkRefernceNumberUsecase,
    this._getSignStatusForV2Usecase,
  ) : super(TemplatePageState());

  static const int maxSizeInBytes = 15 * 1024 * 1024;
  static const int maxFileCount = 10;

  Future<String> getLocation() async {
    return await _locationService.getLocation();
  }

  Future<String> getGeoTaggingLocation() async {
    return await _locationService.getGeoTaggingLocation();
  }

  Future<void> fetchData(bool isLinkenvelope) async {
    state = state.copyWith(isInitializing: true, isLoading: true);
    print("Fetching data...");
    try {
      final items = await _getTemplatesUseCase.call(isLinkenvelope);

      List<TemplateEntity> templates = [];
      List<TemplateFolderEntity> folders = [];

      for (var item in items) {
        if (item.isFolder) {
          // Since we know it's a folder, we can safely cast it
          folders.add(item as TemplateFolderEntity);
        } else {
          // Since we know it's not a folder, we can safely cast it
          templates.add(item as TemplateEntity);
        }
      }

      // Update the state
      state = TemplatePageState(
        isLoading: false,
        hasTemplateFolders: folders.isNotEmpty,
        hasTemplates: templates.isNotEmpty,
        templates: templates,
        folders: folders,
        filteredTemplates: templates,
        filteredTemplateFolders: folders,
        templateInitiationFormState: const TemplateInitiationFormState(
            envelopeName: '', referenceNumber: ''),
      );

      print(
          "Data fetched: Folders = ${folders.length}, Templates = ${templates.length}");
    } catch (e) {
      print("Error fetching data: $e");
      state = state.copyWith(
        error: e.toString(),
      );
    } finally {
      state = state.copyWith(isInitializing: false, isLoading: false);
    }
  }

  Future<void> handleAssignParticipantsClick(
      BuildContext context, TemplateEntity template) async {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) =>
              TemplateAssignParticipantsWidget(template: template)),
    );
  }

  Future<void> fetchAllSigners(WidgetRef ref) async {
    if (state.allParticipants.isNotEmpty) {
      return; // Already fetched
    }

    state = state.copyWith(isLoading: true);
    try {
      final signers = await _getAllSignersUseCase.call();
      final currentUser = ref.read(authProvider).user;
      final currentUserAlreadyAdded = isCurrentUserAlreadyAdded(ref);

      if (currentUser != null) {
        // Create ME participant entity
        final meParticipant = ParticipantEntity(
          email: currentUser.email,
          name: 'ME',
          subscriberId: currentUser.subscriberId,
          isExternal: false,
        );

        // Update state with ME user and initialize filtered participants with just ME
        state = state.copyWith(
            currentUser: meParticipant,
            allParticipants: signers,
            filteredParticipants:
                currentUserAlreadyAdded ? [] : [meParticipant]);
      }
    } catch (e) {
      print("Error fetching signers: $e");
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void updateEnvelopeName(String name) {
    state = state.copyWith(
      templateInitiationFormState: state.templateInitiationFormState.copyWith(
        envelopeName: name,
      ),
    );
  }

  void updateReferenceNumber(String referenceNumber) {
    state = state.copyWith(
      templateInitiationFormState: state.templateInitiationFormState.copyWith(
        referenceNumber: referenceNumber,
      ),
      referenceNumberExists: false,
    );
  }

  void updateformTemplateFlowEnvelopeName(String name) {
    state = state.copyWith(
      formTemplateFlowState: state.formTemplateFlowState.copyWith(
        envelopeName: name,
      ),
    );
  }

  void updateformTemplateFlowReferenceNumber(String referenceNumber) {
    state = state.copyWith(
      formTemplateFlowState: state.formTemplateFlowState.copyWith(
        referenceNumber: referenceNumber,
      ),
      referenceNumberExists: false,
    );
  }

  Future<void> _convertControlsToElements(
      WidgetRef ref, BuildContext context) async {
    List<DraggableElementEntity> allControls = [];

    // Extract existing participants from state.controls
    final existingParticipants = state.controls
        .map((control) => control.participant)
        .whereType<
            ParticipantEntity>() // Ensure only valid ParticipantEntity objects
        .toList();

    // Iterate through each document's controls in flexiFormControlDetails
    state.flexiFormControlDetails?.forEach((documentId, controlDetails) {
      for (var signingControl in controlDetails.pfConfigList) {
        // Skip controls where assignedTo is 0
        if (signingControl.assignedTo <= 0) continue;

        final signatoryIndex = signingControl.assignedTo - 1;
        final assignedSignatory =
            signatoryIndex < controlDetails.signatoryList.length
                ? controlDetails.signatoryList[signatoryIndex]
                : const SignatoryEntity(signerType: 'Signatory1');

        final formattedSignerType = assignedSignatory.signerType
            .replaceAllMapped(RegExp(r'Signatory(\d+)'),
                (match) => 'Signatory ${match.group(1)}');

        print('Assigned Signatory - $assignedSignatory');
        // Determine if this is an unassigned signatory (no email and subscriberId = 0)
        final isUnassignedSignatory = assignedSignatory.emailId == null &&
            assignedSignatory.subscriberId == 0;

        final colorIndex =
            signatoryIndex >= 0 ? signatoryIndex : existingParticipants.length;

        final colorSet =
            ParticipantColorManager.getColorSetForIndex(colorIndex);

        // Create participant entity with appropriate name/email labels
        final participant = ParticipantEntity(
          email: isUnassignedSignatory
              ? '$formattedSignerType Email'
              : assignedSignatory.emailId,
          subscriberId: assignedSignatory.subscriberId,
          name: isUnassignedSignatory
              ? '$formattedSignerType Name'
              : assignedSignatory.name,
          role: signingControl.controlId == 0
              ? ParticipantRole.reviewer
              : ParticipantRole.signer,
          borderColor: colorSet.border,
          backgroundColor: colorSet.background,
        );

        print('Participant role - ${participant.role}');

        // Use the toEntity method to convert SigningControlEntity to DraggableElementEntity
        final draggableElement = signingControl.toEntity(
          participant: participant,
          ref: ref,
          templateDetails: state.templateDetails,
          context: context,
        );
        // If unassigned signatory, modify the label based on placeholder type
        if (isUnassignedSignatory && signingControl.placeHolder != null) {
          final modifiedElement = draggableElement.copyWith(
              label: '$formattedSignerType ${signingControl.placeHolder}');
          allControls.add(modifiedElement);
        } else {
          allControls.add(draggableElement);
        }
      }
    });

    // Update state with converted controls
    state = state.copyWith(controls: allControls);
  }

  void rescaleControlsToActualSize(
    double containerWidth,
    List<PdfPageData> pdfPages,
  ) {
    print('\n=== RESCALE START ===');
    print('Container width: $containerWidth');
    print('PDF pages count: ${pdfPages.length}');
    print('PDF pages details:');
    for (var page in pdfPages) {
      print(
          'Doc ${page.documentIndex} Page ${page.pageIndex}: ${page.originalSize}');
    }

    Map<String, double> heightMap = {};
    double currentHeight = 0;

    for (var page in pdfPages) {
      String pageKey = '${page.documentIndex}_${page.pageIndex}';
      heightMap[pageKey] = currentHeight;
      double scaleFactor = containerWidth / page.originalSize.width;
      double pageHeight = page.originalSize.height * scaleFactor;

      print('\nPage $pageKey:');
      print('- Original size: ${page.originalSize}');
      print('- Scale factor: $scaleFactor');
      print('- Scaled height: $pageHeight');
      print('- Starting at Y: $currentHeight');

      currentHeight += pageHeight;
    }

    print('\nHeight map for pages:');
    heightMap.forEach((key, value) => print('$key -> $value'));

    print('\nControls to process:');
    state.controls.forEach((control) {
      print(
          'Control: docIndex=${control.documentIndex}, pageIndex=${control.pageIndex}');
    });

    final updatedControls = state.controls.map((control) {
      print('\n-------------------');
      String pageKey = '${control.documentIndex}_${control.pageIndex}';
      print('Processing control for $pageKey:');
      print('- Control details: ${control.dataControlId} (${control.type})');
      print('- Original position: ${control.position}');

      try {
        // Print matching criteria
        print('Looking for page with:');
        print('- Document index: ${control.documentIndex}');
        print('- Page index: ${control.pageIndex}');

        var pageData = pdfPages.firstWhere(
          (page) {
            print(
                'Checking page: doc=${page.documentIndex}, page=${page.pageIndex}');
            return page.documentIndex == control.documentIndex &&
                page.pageIndex == control.pageIndex;
          },
        );

        final scaled = PositionUtils.scaleToActualSize(
          coordinates: UiCoordinates(
            position: control.position,
            size: control.size,
          ),
          originalPageSize: PositionUtils.defaultPageSize,
          actualPageSize: pageData.originalSize,
          containerWidth: containerWidth,
        );

        double yOffset = heightMap[pageKey] ?? 0;
        print('- Scaled position: ${scaled.position}');
        print('- Height offset: $yOffset');
        print(
            '- Final position: (${scaled.position.dx}, ${scaled.position.dy + yOffset})');

        return control.copyWith(
          position: Offset(scaled.position.dx, scaled.position.dy + yOffset),
          size: scaled.size,
        );
      } catch (e) {
        print('!!! ERROR: Could not find matching page for control');
        print('Available page combinations:');
        pdfPages.forEach(
            (p) => print('doc=${p.documentIndex}, page=${p.pageIndex}'));
        return control;
      }
    }).toList();

    state = state.copyWith(controls: updatedControls);
    print('\n=== RESCALE END ===\n');
  }

  Future<void> fetchTemplateData(
      int templateId, WidgetRef ref, BuildContext context) async {
    state = state.copyWith(isLoading: true);

    try {
      // First fetch all document details
      await fetchFlexiFormDetails(templateId);

      if (state.templateDetails.isEmpty) {
        throw Exception('No documents found for this template');
      }

      if (state.flexiFormControlDetails == null) {
        state = state.copyWith(
          flexiFormControlDetails: {},
        );
      }

      // Now fetch controls for each document
      for (var document in state.templateDetails) {
        if (document.documentId != null) {
          await fetchFlexiFormControls(
            templateId,
            document.documentId!,
          );
        }
      }

      if (state.flexiFormControlDetails?.isEmpty ?? true) {
        throw Exception('No control details found');
      }

      // Wait for next frame to ensure PDF viewer is initialized
      await Future.delayed(const Duration(milliseconds: 100));

      await _convertControlsToElements(ref, context);

      print('TemplateCOntrols - ${state.flexiFormControlDetails}');
      print('controls - ${state.controls}');
    } catch (e) {
      print("Error fetching template data: $e");
      // You might want to show an error notification here
      _notificationService.showErrorSnackBar('Failed to load template data');
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> fetchFlexiFormDetails(int templateId) async {
    state = state.copyWith(isLoading: true);
    try {
      final details = await _getFlexiformTemplateDetailsById.call(templateId);
      print('TemplateDetails - $details');
      // Ensure we have valid details before updating state
      if (details.isNotEmpty) {
        state = state.copyWith(
          templateDetails: details,
          flexiFormControlDetails:
              state.flexiFormControlDetails ?? {}, // Initialize if null
        );
      } else {
        throw Exception('No template details returned');
      }
    } catch (e) {
      print("Error fetching flexiform details: $e");
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> fetchFlexiFormControls(int templateId, int pfDocumentId) async {
    state = state.copyWith(isLoading: true);
    try {
      final flexiFormControlDetails =
          await _getFlexiformTemplateControlsById.call(
        templateId,
        pfDocumentId,
      );

      print('Flexiform Controls - $flexiFormControlDetails');

      // Filter out controls with assignedTo value of 0
      final filteredPfConfigList = flexiFormControlDetails.pfConfigList
          .where((control) => (control.assignedTo > 0))
          .toList();

      // Create a modified version of flexiFormControlDetails with filtered pfConfigList
      final filteredFlexiFormControlDetails = flexiFormControlDetails.copyWith(
        pfConfigList: filteredPfConfigList,
      );

      final existingControls = Map<int, FlexiFormControlDetailsEntity>.from(
          state.flexiFormControlDetails ?? {});

      // Add new filtered flexiFormControlDetails to map
      existingControls[pfDocumentId] = filteredFlexiFormControlDetails;

      // state = state.copyWith(flexiFormControlDetails: existingControls);

      if (existingControls.length == 1) {
        int nullSignatories = flexiFormControlDetails.signatoryList
            .where((signatory) =>
                (signatory.emailId == null && signatory.subscriberId == 0) ||
                (signatory.name?.startsWith('Signatory') ?? false))
            .length;

        List<ParticipantEntity> existingParticipants = flexiFormControlDetails
            .signatoryList
            .where((signatory) =>
                signatory.emailId != null &&
                !(signatory.name?.startsWith('Signatory') ?? false))
            .map((signatory) => ParticipantEntity(
                  email: signatory.emailId,
                  subscriberId: signatory.subscriberId,
                  name: signatory.name,
                  role: signatory.signerType.startsWith('Signatory')
                      ? ParticipantRole.signer
                      : ParticipantRole.reviewer,
                ))
            .toList();

        state = state.copyWith(
          flexiFormControlDetails: existingControls,
          signatoryCount: flexiFormControlDetails.signatoryList.length,
          requiredParticipants: nullSignatories,
          selectedParticipants: existingParticipants,
        );
      } else {
        state = state.copyWith(flexiFormControlDetails: existingControls);
      }
    } catch (e) {
      print("Error fetching flexiform details: $e");
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  List<Widget> buildTemplateControls({
    required TransformationController transformationController,
    required ValueNotifier<bool> scrollEnabled,
    required WidgetRef ref,
    TemplateEntity? template,
  }) {
    final pdfState = ref.watch(pdfViewerProvider);
    final currentUser = ref.watch(authProvider).user;
    final participants = state.selectedParticipants;

    return state.controls.map((control) {
      final signatureNeeded = participants.isNotEmpty &&
          template != null &&
          ((state.selectedParticipants.any((participant) =>
                      participant.email == currentUser!.email) &&
                  (template.type == 3 || template.type == 4)) ||
              (state.selectedParticipants.first.email == currentUser!.email &&
                  (template.type == 1 || template.type == 2)));

      final isCurrentUserPlaceholder =
          (control.participant!.email == currentUser?.email) && signatureNeeded;

      return DraggableSigningPlaceholderWidget(
        key: ValueKey('${control.dataControlId}_${control.documentId}'),
        element: control,
        transformationController: transformationController,
        onClick: (control, context, ref) {
          if (!isCurrentUserPlaceholder) return;

          onHandleControlClick(control, context, ref);
          print('${control.dataControlId} clicked');
        },
        isInteractionAllowed: false,
        scrollEnabled: scrollEnabled,
        totalPages: pdfState.totalPages,
        signatureNeeded: isCurrentUserPlaceholder,
      );
    }).toList();
  }

  void onHandleControlClick(
      DraggableElementEntity control, BuildContext context, WidgetRef ref) {
    final currentUser = ref.read(authProvider).user;

    switch (control.type) {
      case PlaceholderType.signature:
        _handleSignatureClick(control, context);
        break;

      case PlaceholderType.textbox:
        openCustomBottomSheet(
          context: context,
          child: TextboxFormWidget(
            isTextbox: true,
            label: 'Textbox',
            initialText: control.data ?? '',
            hintText: 'Enter text here',
            onApplyPressed: (value) {
              _updateField(value, control, context);
            },
          ),
        );
        break;

      case PlaceholderType.checkbox:
        _handleCheckboxClick(control, context);
      case PlaceholderType.radio:
        _handleRadioClick(control, context);
        break;

      case PlaceholderType.qrCode:
      case PlaceholderType.qrDisclaimer:
        break;

      case PlaceholderType.photo:
        openCustomBottomSheet(
            context: context,
            child: UploadImageWidget(
              label: 'Upload Photo',
              onUploadClick: (value) {
                _updateField(value, control, context);
              },
            ));
        break;
      case PlaceholderType.stamp:
        openCustomBottomSheet(
            context: context,
            child: UploadImageWidget(
              label: 'Company stamp',
              onUploadClick: (value) {
                _updateField(value, control, context);
              },
            ));
        break;

      case PlaceholderType.name:
        openCustomBottomSheet(
          context: context,
          child: TextboxFormWidget(
            label: 'Name',
            hintText: 'Enter name',
            initialText: control.data ?? currentUser?.name ?? '',
            onApplyPressed: (value) {
              _updateField(value, control, context);
            },
          ),
        );
        break;
      case PlaceholderType.email:
        openCustomBottomSheet(
          context: context,
          child: TextboxFormWidget(
            label: 'Email',
            hintText: 'Enter email',
            initialText: control.data ?? currentUser?.email ?? '',
            onApplyPressed: (value) {
              _updateField(value, control, context);
            },
          ),
        );
        break;
      case PlaceholderType.designation:
        openCustomBottomSheet(
          context: context,
          child: TextboxFormWidget(
            label: 'Designation',
            hintText: 'Enter designation',
            initialText: control.data ??
                currentUser?.profileDetailsEntity!.designation! ??
                '',
            onApplyPressed: (value) {
              _updateField(value, control, context);
            },
          ),
        );
        break;
      case PlaceholderType.department:
        openCustomBottomSheet(
          context: context,
          child: TextboxFormWidget(
            label: 'Department',
            initialText: control.data ??
                currentUser?.profileDetailsEntity!.department! ??
                '',
            hintText: 'Enter department',
            onApplyPressed: (value) {
              _updateField(value, control, context);
            },
          ),
        );
        break;
      case PlaceholderType.mobile:
        openCustomBottomSheet(
          context: context,
          child: NumericTextboxFormWidget(
            label: 'Mobile number',
            initialText: control.data ?? '',
            hintText: 'Enter mobile number',
            isMobileNumber: true,
            onApplyPressed: (value) {
              _updateField(value, control, context);
            },
          ),
        );

      case PlaceholderType.idNumber:
        openCustomBottomSheet(
          context: context,
          child: NumericTextboxFormWidget(
            label: 'Identification number',
            initialText: control.data ?? '',
            hintText: 'Eg: 234567865432111',
            isMobileNumber: false,
            onApplyPressed: (value) {
              _updateField(value, control, context);
            },
          ),
        );
        break;

      case PlaceholderType.initials:
        openCustomBottomSheet(
          context: context,
          child: const AddInitialsWidget(),
        );
        break;
    }
  }

  // Private helper methods
  void _handleSignatureClick(
      DraggableElementEntity control, BuildContext context) {
    openCustomBottomSheet(
      context: context,
      child: const SignatureTypeBottomSheet(
        flowType: FlowType.templateFlow,
      ),
    );
  }

  void _handleCheckboxClick(
      DraggableElementEntity control, BuildContext context) {
    // Update the controls list by toggling the isChecked property
    final updatedControls = state.controls.map((e) {
      if (e.id == control.id) {
        return e.copyWith(
            isChecked: !(e.isChecked ??
                false)); // Toggle based on the actual value of e.isChecked
      }
      return e;
    }).toList();

    // Update the state with the new controls list
    state = state.copyWith(controls: updatedControls);
  }

  void _handleRadioClick(DraggableElementEntity control, BuildContext context) {
    // Get all controls with the same group name
    final groupControls = state.controls
        .where((e) =>
            e.groupName != null &&
            e.groupName!.isNotEmpty &&
            e.groupName == control.groupName)
        .toList();

    if (groupControls.isEmpty) {
      return; // No group controls found, exit early
    }

    // Extract options from the group controls
    final options = groupControls
        .map((e) => e.caption != null && e.caption!.isNotEmpty
            ? e.caption!
            : 'Option ${groupControls.indexOf(e) + 1}')
        .toList();

    // Get the option text for the clicked control
    final clickedOption =
        control.caption ?? 'Option ${groupControls.indexOf(control) + 1}';

    // Find the selected index of the clicked option
    final selectedIndex = options.indexOf(clickedOption);

    // Update all controls in the same group
    final updatedControls = List<DraggableElementEntity>.from(state.controls);

    for (int i = 0; i < updatedControls.length; i++) {
      final e = updatedControls[i];
      if (control.groupName != null && e.groupName == control.groupName) {
        final controlOption =
            e.caption ?? 'Option ${groupControls.indexOf(e) + 1}';

        final isSelected = options.indexOf(controlOption) == selectedIndex;

        // Replace the control with updated version
        updatedControls[i] = e.copyWith(
          selectedOptionIndex: selectedIndex,
          isChecked: isSelected,
          data: isSelected ? clickedOption : null,
        );
      }
    }

    print("Selected radio option: $clickedOption at index: $selectedIndex");

    // Update the state
    state = state.copyWith(controls: updatedControls);
  }

  void handleInitialsField(
      BuildContext context, DraggableElementEntity element) {
    openCustomBottomSheet(
      context: context,
      child: const AddInitialsWidget(),
    );
  }

  _updateField(
      String value, DraggableElementEntity control, BuildContext context) {
    final updatedControls = state.controls.map((c) {
      if (c.dataControlId == control.dataControlId) {
        return control.copyWith(data: value);
      }
      return c;
    }).toList();
    print('state.controls - ${state.controls}');
    print('updatedControls - $updatedControls');

    state = state.copyWith(controls: updatedControls);

    print(' State controls - ${state.controls}');

    Navigator.pop(context);
  }

  void handlePreviewProceedClick(
    BuildContext context,
    WidgetRef ref,
    TemplateEntity template,
    bool isFlexiForm,
  ) async {
    print('Status - ${state.signingStatus}');

    final currentUser = ref.watch(authProvider.notifier).currentUser;

    print('Envelope workflow type - ${template.type}');

    print('Current user email - ${currentUser!.email}');

    bool hasSignaturePlaceholder = state.controls.any((element) =>
        element.participant!.email == currentUser.email &&
        element.type == PlaceholderType.signature);

    if (((state.selectedParticipants.any(
                    (participant) => participant.email == currentUser.email) &&
                (template.type == 3 || template.type == 4)) ||
            (state.selectedParticipants.first.email == currentUser.email &&
                (template.type == 1 || template.type == 2))) &&
        state.signingStatus == SigningStatus.notNeeded &&
        hasSignaturePlaceholder) {
      state = state.copyWith(signingStatus: SigningStatus.pending);
    }

    if (!((state.selectedParticipants
                .any((participant) => participant.email == currentUser.email) &&
            (template.type == 3 || template.type == 4)) ||
        (state.selectedParticipants.first.email == currentUser.email &&
            (template.type == 1 || template.type == 2)))) {
      state = state.copyWith(signingStatus: SigningStatus.notNeeded);
    }

    switch (state.signingStatus) {
      case SigningStatus.notNeeded:
        print('signatures not needed');
        break;
      case SigningStatus.pending:
        openCustomBottomSheet(
          context: context,
          child: const SignEnvelopeBottomSheet(
            flowType: FlowType.templateFlow,
          ),
        );
        return;
      case SigningStatus.processing:
        if (ref.watch(userSignatureProvider).v2OrV3Enabled) {
          print('handling v2 and v3 signatures');
          if (ref.watch(userSignatureProvider).version == SignatureType.v3) {
            // onToV3(context);
            print('handling v3 signatures');
          }
        }
        return;
      case SigningStatus.signed:
        print('Signatures handled');
        break;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TemplateOptionalSettingsPage(
          template: template,
          isFlexiForm: isFlexiForm,
        ),
      ),
    );
  }

  void onToV3(BuildContext context) {
    print('opening V3 otp bottomsheet');
    openCustomBottomSheet(
      context: context,
      isFlexible: false,
      child: const V3OtpBottomsheet(
        flowType: FlowType.templateFlow,
      ),
    );
  }

  Future<void> handleV3ProcessForTemplateInitiation(
      BuildContext context, WidgetRef ref) async {
    if (ref.read(signatureProvider).showVisualAppearence) {
      print('showVisualAppearence');
      ref.read(signatureProvider.notifier).applySignature(
        context,
        (base64Data) {
          if (base64Data != null) {
            ref.read(userSignatureProvider.notifier).addSignature(base64Data);
          }
        },
        false,
      );
    } else {
      ref.read(signatureProvider.notifier).addV3Badge();
      context.pop();
    }

    ref.read(userSignatureProvider.notifier).setVersionToV3();
    updateSignatureStatus(SigningStatus.signed);
  }

  updateSignatureStatus(SigningStatus status) {
    state = state.copyWith(signingStatus: status);
  }

  void updateCurrentDocument(int newIndex) {
    state = state.copyWith(currentTemplateDocIndex: newIndex);
  }

  void updateCurrentPage(int newIndex) {
    state = state.copyWith(currentPageIndex: newIndex);
  }

  bool isCurrentUserAlreadyAdded(WidgetRef ref) {
    final currentUser = ref.read(authProvider).user;
    final addedParticipants = state.selectedParticipants;
    return addedParticipants
        .any((participant) => participant.email == currentUser!.email);
  }

  void searchParticipants(String query, WidgetRef ref) {
    // Always include ME user at the top regardless of search query
    if (query.length < 4) {
      state = state.copyWith(
          filteredParticipants:
              isCurrentUserAlreadyAdded(ref) ? [] : [state.currentUser]);
      return;
    }

    final existingParticipants = state.selectedParticipants;

    final filtered = state.allParticipants.where((participant) {
      final nameLower = participant.name?.toLowerCase() ?? '';
      final emailLower = participant.email?.toLowerCase() ?? '';
      final queryLower = query.toLowerCase();

      // Skip the current user in the filtered list since we'll add it separately at the top
      if (participant.email == state.currentUser.email) {
        return false;
      }

      final isAlreadyAdded = existingParticipants.any(
        (existing) =>
            existing.email?.toLowerCase() == participant.email?.toLowerCase(),
      );

      return (nameLower.contains(queryLower) ||
              emailLower.contains(queryLower)) &&
          !isAlreadyAdded;
    }).toList();

    // Create a new list with ME at the top, followed by filtered results
    final result = isCurrentUserAlreadyAdded(ref)
        ? <ParticipantEntity>[]
        : <ParticipantEntity>[state.currentUser];

    if (filtered.isNotEmpty) {
      result.addAll(filtered);
    }

    state = state.copyWith(filteredParticipants: result);
  }

  void addParticipant(ParticipantEntity participant, int slotIndex) {
    final flexiFormTemplateDetails =
        state.flexiFormControlDetails?[state.templateDetails.first.documentId];
    final signatories = flexiFormTemplateDetails?.signatoryList ?? [];

    // Check if this slot was originally null (meaning it's assignable)
    if (slotIndex >= signatories.length ||
        (signatories[slotIndex].emailId != null &&
                signatories[slotIndex].emailId!.isNotEmpty) &&
            !(signatories[slotIndex].name?.startsWith('Signatory') ?? false)) {
      return; // Can't assign to pre-filled slots
    }

    // Update selected participants list
    final currentSelected =
        List<ParticipantEntity>.from(state.selectedParticipants);
    while (currentSelected.length <= slotIndex) {
      currentSelected.add(ParticipantEntity()); // Add empty slots if needed
    }
    currentSelected[slotIndex] =
        participant.copyWith(role: ParticipantRole.signer);

    // Update controls that belong to this slot
    final updatedControls = state.controls.map((control) {
      // Check if this control belongs to the slot we're updating (AssignedTo is 1-based index)
      if ((control.participant!.subscriberId == 0 ||
              control.participant!.subscriberId ==
                  signatories[slotIndex].subscriberId) &&
          (control.participant!.email == 'Signatory ${slotIndex + 1} Email' ||
              control.participant!.email == signatories[slotIndex].emailId)) {
        // Match the slot's signatory type
        return control.copyWith(
          participant: control.participant!.copyWith(
            name: participant.name,
            email: participant.email,
            subscriberId: participant.subscriberId,
            role: (control.participant!.email ?? '').startsWith('Signatory')
                ? ParticipantRole.signer
                : ParticipantRole.reviewer,
          ),
          // Update label if it was a placeholder with signatory prefix
          label: control.label.startsWith('Signatory ${slotIndex + 1}')
              ? control.label.replaceFirst(
                  'Signatory ${slotIndex + 1}', participant.name ?? 'Name')
              : control.label,
        );
      }
      return control;
    }).toList();

    // Update state with all changes
    state = state.copyWith(
      selectedParticipants: currentSelected,
      filteredParticipants: [],
      controls: updatedControls,
    );
  }

  void saveParticipantChanges() {
    state = state.copyWith(
      originalParticipantsWhileUpdate: List.from(state.selectedParticipants),
      originalControlsWhileUpdate: List.from(state.controls),
    );
  }

  void resetParticipants() {
    state = state.copyWith(
      selectedParticipants:
          List.from(state.originalParticipantsWhileUpdate ?? []),
      controls: List.from(state.originalControlsWhileUpdate ?? []),
    );
  }

  void clearFilteredParticipants() {
    // Reset to showing only the ME user instead of an empty list
    state = state.copyWith(filteredParticipants: []);
  }

  bool areAllParticipantsAssigned() {
    return state.selectedParticipants.length == state.signatoryCount &&
        state.selectedParticipants.every((participant) =>
            participant.email != null && participant.email!.isNotEmpty);
  }

  void removeParticipant(int slotIndex) {
    final controls =
        state.flexiFormControlDetails?[state.templateDetails.first.documentId];
    final signatories = controls?.signatoryList ?? [];

    if (slotIndex >= signatories.length ||
        signatories[slotIndex].emailId != null) {
      return;
    }

    // Create a copy of current participants
    final currentSelected =
        List<ParticipantEntity>.from(state.selectedParticipants);
    final removedParticipant = currentSelected[slotIndex];

    // Replace with empty participant instead of removing
    currentSelected[slotIndex] = ParticipantEntity();

    // Update controls
    final updatedControls = state.controls.map((control) {
      if (control.participant!.subscriberId ==
              removedParticipant.subscriberId &&
          control.participant!.email == removedParticipant.email) {
        return control.copyWith(
          participant: control.participant!.copyWith(
            name: 'Signatory ${slotIndex + 1} Name',
            email: 'Signatory ${slotIndex + 1} Email',
            subscriberId: 0,
          ),
          label: control.label.startsWith(removedParticipant.name ?? '')
              ? control.label.replaceFirst(
                  removedParticipant.name ?? '', 'Signatory ${slotIndex + 1}')
              : control.label,
        );
      }
      return control;
    }).toList();

    state = state.copyWith(
      selectedParticipants: currentSelected,
      controls: updatedControls,
    );
  }

  void setRequiredParticipants(int count) {
    state = state.copyWith(requiredParticipants: count);
  }

  bool areAllSlotsFilled() {
    return state.selectedParticipants.length == state.requiredParticipants &&
        state.selectedParticipants
            .every((participant) => participant.email != null);
  }

  void updateEmailPreference(int participantIndex, String preference) {
    // Create a new list to ensure state immutability
    final updatedPreferences =
        List<String>.from(state.emailIdSelectedPreference);

    // Ensure the list is long enough
    while (updatedPreferences.length <= participantIndex) {
      updatedPreferences.add("Primary"); // Default value
    }

    // Update the preference
    updatedPreferences[participantIndex] = preference;

    // Update state with new preferences
    state = state.copyWith(
      emailIdSelectedPreference: updatedPreferences,
    );
  }

  void setSignatureAdded(bool isSignatureAdded) {
    state = state.copyWith(isSignatureAdded: isSignatureAdded);
  }

  void setEnvelopeExpiry(String expiry) {
    state = state.copyWith(envelopeExpiry: expiry);
  }

  void setWatermark(String watermark) {
    state = state.copyWith(watermark: watermark);
  }

  void setReminder(String reminder) {
    state = state.copyWith(reminder: reminder);
  }

  void setLanguage(String language) {
    state = state.copyWith(language: language);
  }

  void setAdditionalMessage(String additionalMessage) {
    state = state.copyWith(additionalMessage: additionalMessage);
  }

  void addAttachments(List<EMDocumentEntity> newAttachments) {
    final updatedAttachments = [...state.attachments, ...newAttachments];
    updateAttachments(updatedAttachments);
  }

  void updateAttachments(List<EMDocumentEntity> attachments) {
    print('Updating attachments. Count: ${attachments.length}');
    state = state.copyWith(attachments: attachments);
  }

  void removeAttachment(EMDocumentEntity document) {
    print('Removing attachment: ${document.documentId}');
    final updatedDocuments = [...state.attachments]..remove(document);
    final updatedProgressMap = Map<String, double>.from(state.progressMap)
      ..remove(document.documentId);

    state = state.copyWith(
      attachments: updatedDocuments,
      progressMap: updatedProgressMap,
    );
  }

  void updateProgressMap(String documentId, double progress) {
    final updatedProgressMap = Map<String, double>.from(state.progressMap);
    updatedProgressMap[documentId] = progress;

    print('Updating progress for $documentId:');
    print('Previous progress: ${state.progressMap[documentId]}');
    print('New progress: $progress');
    print('Full progress map: $updatedProgressMap');

    state = state.copyWith(progressMap: updatedProgressMap);
  }

  Future<void> processAttachments(
      BuildContext context, List<PlatformFile> pickedFiles) async {
    for (PlatformFile pickedFile in pickedFiles) {
      try {
        print('Processing file: ${pickedFile.name}');
        final document = EMDocumentEntity(
          documentId: pickedFile.name,
          title: pickedFile.name,
          status: 'uploading',
          createdDate: DateTime.now(),
          fileData: '',
        );
        addAttachments([document]);

        final File file = File(pickedFile.path!);
        int fileSize = file.lengthSync();
        int bytesRead = 0;
        List<int> fileBytes = [];

        final fileStream = file.openRead();

        await for (final chunk in fileStream) {
          fileBytes.addAll(chunk);
          bytesRead += chunk.length;
          double progress = bytesRead / fileSize;

          // Use microtask to prevent UI blocking
          await Future.microtask(() {
            updateProgressMap(pickedFile.name, progress);
          });
        }

        // Update document status to completed
        final updatedDocument = document.copyWith(
          status: 'completed',
          fileData: base64Encode(fileBytes),
        );

        print('File processing complete: ${pickedFile.name}');

        // Update the document in attachments list
        final updatedAttachments = state.attachments
            .map((attachment) => attachment.documentId == document.documentId
                ? updatedDocument
                : attachment)
            .toList();

        updateAttachments(updatedAttachments);
      } catch (e) {
        print('Error processing file ${pickedFile.name}: $e');
        // Update document status to error
        final errorDocument = EMDocumentEntity(
          documentId: pickedFile.name,
          title: pickedFile.name,
          status: 'error',
          createdDate: DateTime.now(),
          fileData: '',
        );

        final updatedAttachments = state.attachments
            .map((attachment) => attachment.documentId == pickedFile.name
                ? errorDocument
                : attachment)
            .toList();

        updateAttachments(updatedAttachments);
      }
    }
  }

  void pickAndProcessAttachments(BuildContext context) async {
    try {
      List<PlatformFile> pickedFiles = await _utils.pickDocumentsFromDevice();
      if (pickedFiles.isEmpty) return;
      await processAttachments(context, pickedFiles);
    } catch (e) {
      print('Error picking/processing attachments: $e');
      _notificationService.showWarningSnackBar(
        'Maximum of 10 docs can be uploaded.',
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 80),
      );
    }
  }

  bool validateForm(TemplatePageState state) {
    return state.envelopeExpiry?.isNotEmpty == true &&
        state.watermark?.isNotEmpty == true &&
        state.language != null &&
        state.reminder != null &&
        state.additionalMessage?.isNotEmpty == true &&
        state.attachments.isNotEmpty;
  }

  void handleInitiateFlexiFormTemplateClick(
      int templateId, WidgetRef ref, BuildContext context) async {
    await initiateFlexiformTemplate(templateId, ref, context);
  }

  Future<void> initiateFlexiformTemplate(
    int templateId,
    WidgetRef ref,
    BuildContext context,
  ) async {
    state = state.copyWith(isLoading: true);
    final currentUser = ref.watch(authProvider.notifier).currentUser;
    final userSignatureState = ref.watch(userSignatureProvider);
    final signatureState = ref.watch(signatureProvider);
    final groupedControls = state.controls
        .where((control) => control.type != PlaceholderType.signature)
        .where((control) => control.participant!.email == currentUser!.email)
        .fold<Map<int, List<DraggableElementEntity>>>({}, (map, control) {
      if (control.documentId != null) {
        final list = map[control.documentId] ?? [];
        list.add(control);
        map[control.documentId!] = list;
      }
      return map;
    });

    final controlInfo = groupedControls.entries.map((entry) {
      final documentId = entry.key;
      final controls = entry.value;

      final controlList = controls
          .where((c) => c.participant!.email == currentUser!.email)
          .map((control) {
        String controlValue = '';

        // Determine control value based on type
        switch (control.type) {
          case PlaceholderType.name:
            controlValue = control.data ?? currentUser?.name ?? '';
            break;
          case PlaceholderType.email:
            controlValue = control.data ?? currentUser?.email ?? '';
            break;
          case PlaceholderType.department:
            controlValue = control.data ??
                currentUser?.profileDetailsEntity?.department ??
                '';
            break;
          case PlaceholderType.designation:
            controlValue = control.data ??
                currentUser?.profileDetailsEntity?.designation ??
                '';
            break;
          case PlaceholderType.initials:
            controlValue = control.participant!.email == currentUser!.email
                ? signatureState.userInitials ?? ''
                : '';
            break;
          case PlaceholderType.checkbox:
          case PlaceholderType.radio:
            controlValue = control.isChecked ?? false ? 'true' : '';
            break;
          default:
            controlValue = control.data ?? '';
        }

        return ControlList(
          dataControlId: control.dataControlId ?? '',
          controlValue: controlValue,
        );
      }).toList();

      return ControlInfoDTO(
        pfDocumentId: documentId,
        controlList: controlList,
      );
    }).toList();

    final hsmCertificateId = currentUser!.isHsmEnabled!
        ? signatureState.selectedHsmCertificateId
        : -1;
    final hsmCertificatePin = currentUser.isHsmEnabled!
        ? signatureState.selectedHsmCertificatePin
        : '';

    final esignVersion = userSignatureState.version == SignatureType.v2
        ? 2
        : userSignatureState.version == SignatureType.v3
            ? 3
            : null;

    String getSigningReason() {
      switch (userSignatureState.version) {
        case SignatureType.eSignature:
          return (currentUser.isLocationEnabled ?? false)
              ? signatureState.signingReason
              : '';
        case SignatureType.v2:
        case SignatureType.v3:
          return signatureState.signingReason;
      }
    }

    final isParticipantInList = state.selectedParticipants.isNotEmpty
        ? ((state.selectedParticipants.any((participant) {
                  return (participant.email == currentUser.email) &&
                      (participant.signingFlowType == WorkflowType.parallel);
                })) ||
                (state.selectedParticipants.first.email == currentUser.email &&
                    state.selectedParticipants.first.signingFlowType ==
                        WorkflowType.series)) &&
            state.selectedParticipants.first.email != currentUser.email
        : false;

    final reason = isParticipantInList
        ? state.controls.any((element) =>
                element.participant!.email == currentUser.email &&
                element.type == PlaceholderType.signature)
            ? getSigningReason()
            : 'Reviewing'
        : 'Initiating';

    final updatedLocation = !(currentUser.isLocationEnabled ?? false) &&
            userSignatureState.version == SignatureType.eSignature
        ? null
        : ref.read(signatureProvider).location;

    final dto = InitiateFlexiformTemplateDto.fromDetails(
      esignVersion: esignVersion,
      location: updatedLocation ?? '',
      geoTagging: await getGeoTaggingLocation(),
      reason: reason,
      templateId: templateId,
      signatories: state.selectedParticipants.asMap().entries.map((entry) {
        final participant = entry.value;
        final index = entry.key;

        final preference = index < state.emailIdSelectedPreference.length
            ? state.emailIdSelectedPreference[index]
            : "Primary";

        int mailSendingOption;
        switch (preference) {
          case "Primary":
            mailSendingOption = 1;
            break;
          case "Secondary":
            mailSendingOption = 2;
            break;
          case "Both":
            mailSendingOption = 3;
            break;
          default:
            mailSendingOption = 1;
        }

        return Signatory(
          mailSendingOptions: mailSendingOption,
          subscriberId: participant.subscriberId ?? 0,
          signatureImage: participant.email == currentUser.email
              ? userSignatureState.base64Signatures.isNotEmpty
                  ? userSignatureState.base64Signatures.last
                  : ''
              : '',
        );
      }).toList(),
      controlInfo: controlInfo,
      hsmCertificateId: hsmCertificateId,
      hsmCertificatePin: hsmCertificatePin,
      optionalSettings: optionalSettingsAvailable()
          ? OptionalSettingsDto(
              envelopeExpirey: state.envelopeExpiry?.isNotEmpty == true
                  ? int.tryParse(state.envelopeExpiry!) ?? 0
                  : 0,
              reminder: convertReminderStringToInt(),
              waterMark: state.watermark ?? '',
              additionalMessage: state.additionalMessage ?? '',
            )
          : null,
      attachments: state.attachments.map((atchmnt) {
        return DocumentUploadDto(
            base64FileData: atchmnt.fileData, documentName: atchmnt.title);
      }).toList(),
    );

    try {
      final response = await _initiateFlexiformTemplateUsecase.call(dto);
      state = state.copyWith(onlineFlexiFormResponse: response);
      print('Response - $response');
      if (response.isSuccess) {
        await handleInitiateTemplateResponse(response, ref, context);
      } else {
        _notificationService
            .showErrorSnackBar('Failed to Initiate envelope, please try again');
      }
    } on CustomException catch (e) {
      print('CustomError initiating envelope: $e');
      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      print('Error initiating envelope: $e');
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      print('State - $state');
      ref.read(signatureProvider.notifier).reset();
      ref.read(userSignatureProvider.notifier).reset();

      state = state.copyWith(isLoading: false);
    }
  }

  handleTemplateInitiationSuccess(
    BuildContext context,
    WidgetRef ref,
    InitiateEnvelopeResponseEntity response,
  ) {
    ref.read(signatureProvider.notifier).reset();
    ref.read(userSignatureProvider.notifier).reset();
    reset();

    openCustomBottomSheet(
      context: context,
      enableSwipeDownToClose: false,
      enableTapToClose: false,
      child: EnvelopeInitiationConfirmBottomsheet(
        initiationType: response.messages.isNotEmpty
            ? getInitiationType(response)
            : InitiationType.initiation,
      ),
    );
  }

  InitiationType getInitiationType(InitiateEnvelopeResponseEntity response) {
    if (response.messages.first.contains('signed')) {
      if (response.messages.first.contains('initiated')) {
        return InitiationType.initiationAndSigning;
      } else {
        return InitiationType.signing;
      }
    } else if (response.messages.first.contains('reviewed')) {
      if (response.messages.first.contains('initiated')) {
        return InitiationType.initiationAndReviewing;
      } else {
        return InitiationType.reviewing;
      }
    } else {
      return InitiationType.initiation;
    }
  }

  Future handleInitiateTemplateResponse(
    InitiateEnvelopeResponseEntity response,
    WidgetRef ref,
    BuildContext context,
  ) async {
    final userSignatureState = ref.watch(userSignatureProvider);

    if (userSignatureState.version == SignatureType.eSignature) {
      handleTemplateInitiationSuccess(context, ref, response);
    } else if (userSignatureState.version == SignatureType.v2) {
      openAadarVerificationView(context, ref, response);
    } else if (userSignatureState.version == SignatureType.v3) {
      onToV3(context);
    }
  }

  Future<bool> checkV2SignStatus(BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);

    try {
      final response = await _getSignStatusForV2Usecase
          .call(state.onlineFlexiFormResponse!.transactionNumber!);

      if (response.response.status!.toLowerCase() == "success") {
        return true;
      } else if ((response.response.errorMessage != null) &&
          response.response.status!.toLowerCase() != "success") {
        _notificationService
            .showErrorSnackBar(response.response.errorMessage ?? "");
        return false;
      } else {
        return false;
      }
    } catch (e) {
      _notificationService.showErrorSnackBar(e.toString());
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> openAadarVerificationView(BuildContext context, WidgetRef ref,
      InitiateEnvelopeResponseEntity response) async {
    print('Redirect URL: ${response.redirectUrl!}');

    try {
      await AadharWebView.show(
        context,
        response.redirectUrl!,
        onComplete: (success) async {
          if (await checkV2SignStatus(context, ref)) {
            print('success');

            _notificationService.showSuccessSnackBar(
                'Aadhaar verification completed successfully');
            handleTemplateInitiationSuccess(context, ref, response);
          }
        },
      );
    } catch (e) {
      print('Error initiating flexi esign: $e');
      _notificationService.showErrorSnackBar(e.toString());
    }
  }

  void handleInitiateFormTemplateClick(
      int templateId, WidgetRef ref, BuildContext context) async {
    await initiateFormTemplate(templateId, ref, context);
  }

  Future<void> initiateFormTemplate(
      int templateId, WidgetRef ref, BuildContext context) async {
    state = state.copyWith(isLoading: true);

    final currentUser = ref.watch(authProvider.notifier).currentUser;
    final userSignatureState = ref.watch(userSignatureProvider);
    final signatureState = ref.watch(signatureProvider);

    final hasInitals = state.controls.any((element) =>
        element.type == PlaceholderType.initials &&
        element.participant!.email == currentUser!.email);

    final hasStampDetails = state.controls.any((element) =>
        element.type == PlaceholderType.stamp &&
        element.participant!.email == currentUser!.email);

    final stampImageBase64 = hasStampDetails
        ? state.controls
                .firstWhere((element) =>
                    element.type == PlaceholderType.stamp &&
                    element.participant!.email == currentUser!.email)
                .data ??
            ''
        : '';

    print(
        'Uploaded documents - ${state.formTemplateFlowState.uploadedDocuments}');

    final hsmCertificateId = currentUser!.isHsmEnabled!
        ? signatureState.selectedHsmCertificateId
        : -1;
    final hsmCertificatePin = currentUser.isHsmEnabled!
        ? signatureState.selectedHsmCertificatePin
        : '';

    final esignVersion = userSignatureState.version == SignatureType.v2
        ? 2
        : userSignatureState.version == SignatureType.v3
            ? 3
            : null;

    String getSigningReason() {
      switch (userSignatureState.version) {
        case SignatureType.eSignature:
          return (currentUser.isLocationEnabled ?? false)
              ? signatureState.signingReason
              : '';
        case SignatureType.v2:
        case SignatureType.v3:
          return signatureState.signingReason;
      }
    }

    final isParticipantInList = state.selectedParticipants.isNotEmpty
        ? ((state.selectedParticipants.any((participant) {
                  return (participant.email == currentUser.email) &&
                      (participant.signingFlowType == WorkflowType.parallel);
                })) ||
                (state.selectedParticipants.first.email == currentUser.email &&
                    state.selectedParticipants.first.signingFlowType ==
                        WorkflowType.series)) &&
            state.selectedParticipants.first.email != currentUser.email
        : false;

    final reason = isParticipantInList
        ? state.controls.any((element) =>
                element.participant!.email == currentUser.email &&
                element.type == PlaceholderType.signature)
            ? getSigningReason()
            : 'Reviewing'
        : 'Initiating';

    final updatedLocation = !(currentUser.isLocationEnabled ?? false) &&
            userSignatureState.version == SignatureType.eSignature
        ? null
        : ref.read(signatureProvider).location;

    final dto = InitiateFormTemplateDto.fromDetails(
      esignVersion: esignVersion,
      location: updatedLocation ?? '',
      reason: reason,
      geoTagging: await getGeoTaggingLocation(),
      templateId: templateId,
      attachments: state.attachments.map((atchmnt) {
        return DocumentUploadDto(
            base64FileData: atchmnt.fileData, documentName: atchmnt.title);
      }).toList(),
      signatories: state.selectedParticipants.asMap().entries.map((entry) {
        final participant = entry.value;
        final index = entry.key;

        final preference = index < state.emailIdSelectedPreference.length
            ? state.emailIdSelectedPreference[index]
            : "Primary";

        int mailSendingOption;
        switch (preference) {
          case "Primary":
            mailSendingOption = 1;
            break;
          case "Secondary":
            mailSendingOption = 2;
            break;
          case "Both":
            mailSendingOption = 3;
            break;
          default:
            mailSendingOption = 1;
        }

        return Signatory(
          mailSendingOptions: mailSendingOption,
          subscriberId: participant.subscriberId ?? 0,
          signatureImage: participant.email == currentUser.email
              ? userSignatureState.base64Signatures.isNotEmpty
                  ? userSignatureState.base64Signatures.last
                  : ''
              : '',
        );
      }).toList(),
      documentIds: state.formTemplateFlowState.uploadedDocuments
          .map((doc) => doc.documentId ?? 0)
          .toList(),
      initials: hasInitals ? signatureState.userInitials ?? '' : null,
      stampDetails: hasStampDetails
          ? StampDetails(stampImage: stampImageBase64, stampName: 'stamp.png')
          : null,
      hsmCertificateId: hsmCertificateId,
      hsmCertificatePin: hsmCertificatePin,
      optionalSettings: optionalSettingsAvailable()
          ? OptionalSettingsDto(
              envelopeExpirey: state.envelopeExpiry?.isNotEmpty == true
                  ? int.tryParse(state.envelopeExpiry!) ?? 0
                  : 0,
              reminder: convertReminderStringToInt(),
              waterMark: state.watermark ?? '',
              additionalMessage: state.additionalMessage ?? '',
            )
          : null,
    );

    try {
      final response = await _initiateFormTemplateUsecase.call(dto);
      state = state.copyWith(onlineFlexiFormResponse: response);
      print('Response - $response');
      if (response.isSuccess) {
        await handleInitiateTemplateResponse(response, ref, context);
      } else {
        _notificationService
            .showErrorSnackBar('Failed to Initiate envelope, please try again');
      }
    } on CustomException catch (e) {
      print('CustomError initiating envelope: $e');
      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      print('Error initiating envelope: $e');
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      print('State - $state');
      ref.read(signatureProvider.notifier).reset();
      ref.read(userSignatureProvider.notifier).reset();

      state = state.copyWith(isLoading: false);
    }
  }

  convertReminderStringToInt() {
    switch (state.reminder) {
      case 'Don’t remind':
        return 0;
      case 'Every day':
        return 1;
      case 'Every 3 day':
        return 3;
      case 'Every 5 day':
        return 5;
      case 'Every 7 day':
        return 7;
      default:
        return 0;
    }
  }

  bool optionalSettingsAvailable() {
    return (state.reminder != null && state.reminder!.isNotEmpty) ||
        (state.watermark != null && state.watermark!.isNotEmpty) ||
        (state.additionalMessage != null &&
            state.additionalMessage!.isNotEmpty) ||
        (state.envelopeExpiry != null && state.envelopeExpiry!.isNotEmpty);
  }

  handleTemplateCardClick(TemplateEntity template, BuildContext context,
      WidgetRef ref, int? linkworklfowId) async {
    if (template.type == 1 || template.type == 3) {
      await fetchTemplateData(template.id, ref, context);

      state = state.copyWith(
        formTemplateFlowState: FormTemplateFlowState(
          currentTemplate: template,
          currentStep: 1,
          totalSteps: 3,
        ),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FormTemplateInitiationPage(
              template: template, linkworklfowId: linkworklfowId),
        ),
      );
      print('Form template click');
    } else if (template.type == 2 || template.type == 4) {
      openCustomBottomSheet(
        context: context,
        child: InitiationBottomSheetWidget(template: template),
      );
    } else {
      print('Unknown template type');
      _notificationService.showErrorSnackBar('Template Type not supported');
    }
  }

  // Form Template Flow Handling

  bool isCurrentStepValid() {
    switch (state.formTemplateFlowState.currentStep) {
      case 1:
        return isFormValid();
      case 2:
        return hasDocuments();
      case 3:
        return areAllParticipantsAssigned();
      default:
        return true;
    }
  }

  bool isFormValid() {
    return state.formTemplateFlowState.envelopeName.isNotEmpty &&
        !state.referenceNumberExists;
  }

  bool hasDocuments() {
    return state.templateDetails.length ==
        state.formTemplateFlowState.documents.length;
  }

  void goToPreviousStep() {
    if (state.formTemplateFlowState.currentStep > 1) {
      state = state.copyWith(
        formTemplateFlowState: state.formTemplateFlowState.copyWith(
          currentStep: state.formTemplateFlowState.currentStep - 1,
        ),
      );
    }
  }

  void goToNextStep(BuildContext context) async {
    await Future.delayed(Duration.zero);
    print('Current referenceNumberExists: ${state.referenceNumberExists}');
    if (state.referenceNumberExists) {
      _notificationService.showErrorSnackBar(
        AppLocalizations.of(context)?.this_document_already_exists ??
            'Duplicate Reference Number',
        margin: const EdgeInsets.only(bottom: 90, right: 16, left: 16),
      );
      return;
    }
    if (state.formTemplateFlowState.currentStep <
        state.formTemplateFlowState.totalSteps) {
      print(
          'Going to next step - current step: ${state.formTemplateFlowState.currentStep} to step: ${state.formTemplateFlowState.currentStep + 1}');
      state = state.copyWith(
        formTemplateFlowState: state.formTemplateFlowState.copyWith(
          currentStep: state.formTemplateFlowState.currentStep + 1,
        ),
      );
    }
  }

  Future<void> checkReferenceNumber(String referenceNumber) async {
    state = state.copyWith(
      isLoading: true,
      formTemplateFlowState: state.formTemplateFlowState.copyWith(
        isLoading: true,
      ),
    );

    try {
      final referenceNumberExists =
          await _checkRefernceNumberUsecase.call(referenceNumber);

      print('Reference number exists: $referenceNumberExists');

      state = state.copyWith(
        formTemplateFlowState: state.formTemplateFlowState.copyWith(
          isLoading: false,
        ),
        isLoading: false,
        referenceNumberExists: referenceNumberExists,
      );

      // Important: Wait for state to be properly updated
      await Future.microtask(() {});
    } catch (e) {
      state = state.copyWith(
        formTemplateFlowState: state.formTemplateFlowState.copyWith(
          isLoading: false,
        ),
        referenceNumberExists: false,
        isLoading: false,
      );
      print('Error checking reference number: $e');
    }
  }

  void addDocuments(List<EMDocumentEntity> documents) {
    state = state.copyWith(
      formTemplateFlowState: state.formTemplateFlowState.copyWith(
        documents: documents,
      ),
    );
  }

  void updateDocument(EMDocumentEntity updatedDocument) {
    final updatedDocuments = state.formTemplateFlowState.documents.map((doc) {
      return doc.documentId == updatedDocument.documentId
          ? updatedDocument
          : doc;
    }).toList();
    state = state.copyWith(
      formTemplateFlowState: state.formTemplateFlowState.copyWith(
        documents: updatedDocuments,
      ),
    );
  }

  void removeDocument(EMDocumentEntity document) {
    final updatedDocuments = [...state.formTemplateFlowState.documents]
      ..removeWhere((doc) => doc.documentId == document.documentId);
    final updatedProgressMap = Map<String, double>.from(state.progressMap)
      ..remove(document.documentId);

    state = state.copyWith(
      formTemplateFlowState: state.formTemplateFlowState.copyWith(
        documents: updatedDocuments,
      ),
      progressMap: updatedProgressMap,
    );
  }

  Future<void> _processPdfs(
    BuildContext context,
    List<PlatformFile> pickedFiles,
    int sectionIndex,
  ) async {
    final existingDocuments = state.formTemplateFlowState.documents;

    // Filter out files that already exist in this section
    pickedFiles = pickedFiles.where((pickedFile) {
      return !existingDocuments.any(
        (document) =>
            document.title == pickedFile.name &&
            document.sectionIndex == sectionIndex,
      );
    }).toList();

    for (PlatformFile pickedFile in pickedFiles) {
      final documentId = '${pickedFile.name}_$sectionIndex';
      final document = EMDocumentEntity(
        documentId: documentId,
        title: pickedFile.name,
        status: 'uploading',
        createdDate: DateTime.now(),
        fileData: '',
        sectionIndex: sectionIndex, // Add section index to document
      );

      // Add document to state
      final updatedDocuments = [
        ...(state.formTemplateFlowState.documents),
        document
      ];
      state = state.copyWith(
        formTemplateFlowState: state.formTemplateFlowState.copyWith(
          documents: updatedDocuments,
        ),
      );

      try {
        final File file = File(pickedFile.path!);
        int fileSize = file.lengthSync();
        int bytesRead = 0;
        List<int> fileBytes = [];

        final fileStream = file.openRead();

        await for (final chunk in fileStream) {
          fileBytes.addAll(chunk);
          bytesRead += chunk.length;
          double progress = bytesRead / fileSize;
          updateProgressMap(documentId, progress);
        }

        String base64File = base64Encode(fileBytes);

        final updatedDocument = document.copyWith(
          status: 'uploaded',
          fileData: base64File,
        );

        // Update document in state
        final newDocuments = state.formTemplateFlowState.documents.map((doc) {
          return doc.documentId == documentId ? updatedDocument : doc;
        }).toList();

        state = state.copyWith(
          formTemplateFlowState: state.formTemplateFlowState.copyWith(
            documents: newDocuments,
          ),
        );
      } catch (e) {
        print('Error processing file $documentId: $e');
        final errorDocument = document.copyWith(status: 'error');

        final newDocuments = state.formTemplateFlowState.documents.map((doc) {
          return doc.documentId == documentId ? errorDocument : doc;
        }).toList();

        state = state.copyWith(
          formTemplateFlowState: state.formTemplateFlowState.copyWith(
            documents: newDocuments,
          ),
        );
      }
    }
  }

  void pickAndProcessDocuments(BuildContext context,
      {required int sectionIndex}) async {
    try {
      List<PlatformFile> pickedFiles = await _utils.pickDocumentsFromDevice();
      if (pickedFiles.isEmpty) return;
      await _processPdfs(context, pickedFiles, sectionIndex);
    } catch (e) {
      print('Error picking/processing documents: $e');
    }
  }

  Future<void> uploadTemplateDocuments() async {
    state = state.copyWith(isLoading: true);

    try {
      List<DocumentUploadDto> documentUploadDtos = [];

      for (int i = 0; i < state.formTemplateFlowState.documents.length; i++) {
        final document = state.formTemplateFlowState.documents[i];
        documentUploadDtos.add(
          DocumentUploadDto.fromTemplateState(
            document,
            state.formTemplateFlowState.currentTemplate!.id,
            i,
            state.formTemplateFlowState.envelopeName,
          ),
        );
      }

      final response = await _documentUploadUsecase.call(documentUploadDtos);
      state = state.copyWith(
        formTemplateFlowState: state.formTemplateFlowState.copyWith(
          uploadedDocuments: response,
        ),
      );
      print('Docs - ${state.formTemplateFlowState.uploadedDocuments}');

      print('State - $state');
    } catch (e) {
      print('Error uploading documents: $e');
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void updateSearchOpened(bool opened) {
    state = state.copyWith(searchOpened: opened);
  }

  void updateSearchQuery(String searchQuery) {
    print('Updating search query to: $searchQuery');

    if (searchQuery == state.searchQuery) return;

    state = state.copyWith(
      searchQuery: searchQuery,
    );

    _filterGlobalResults();
  }

  void resetSearch() {
    state = state.copyWith(
      filteredTemplates: state.templates,
      filteredTemplateFolders: state.folders,
      searchQuery: '',
      searchOpened: false,
    );
  }

  void _filterGlobalResults() {
    final query = state.searchQuery.toLowerCase();

    List<TemplateEntity> filteredTemplates = [];
    List<TemplateFolderEntity> filteredFolders = [];

    // Helper function to search recursively through folders
    void searchInFolder(TemplateFolderEntity folder) {
      for (var item in folder.children) {
        if (item.isFolder) {
          TemplateFolderEntity subFolder = item as TemplateFolderEntity;
          if (subFolder.name.toLowerCase().contains(query)) {
            filteredFolders.add(subFolder);
          }
          searchInFolder(subFolder); // Recursive search in subfolders
        } else {
          TemplateEntity template = item as TemplateEntity;
          if (template.name.toLowerCase().contains(query)) {
            filteredTemplates.add(template);
          }
        }
      }
    }

    // Search in top-level items
    filteredTemplates.addAll(state.templates
        .where((template) => template.name.toLowerCase().contains(query)));

    filteredFolders.addAll(state.folders
        .where((folder) => folder.name.toLowerCase().contains(query)));

    // Search in all folders recursively
    for (var folder in state.folders) {
      searchInFolder(folder);
    }

    state = state.copyWith(
      filteredTemplates: filteredTemplates,
      filteredTemplateFolders: filteredFolders,
    );
  }

  Future<void> handleFlexiFormTemplateProceedClick(
      BuildContext context, WidgetRef ref, TemplateEntity template) async {
    await Future.delayed(Duration.zero);
    if (state.referenceNumberExists) {
      _notificationService.showErrorSnackBar(
        AppLocalizations.of(context)?.this_document_already_exists ??
            'Duplicate Reference Number',
        margin: const EdgeInsets.only(bottom: 90, right: 16, left: 16),
      );
      return;
    } else {
      await fetchTemplateData(template.id, ref, context);

      Navigator.of(context).pop();

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TemplatePreviewPage(
            template: template,
            isFlexiForm: true,
          ),
        ),
      );
    }
  }

  handleV2Process(BuildContext context, WidgetRef ref) {
    if (ref.read(signatureProvider).showVisualAppearence) {
      print('showVisualAppearence');
      ref.read(signatureProvider.notifier).applySignature(
        context,
        (base64Data) {
          if (base64Data != null) {
            ref.read(userSignatureProvider.notifier).addSignature(base64Data);
          }
        },
        false,
      );
    } else {
      ref.read(signatureProvider.notifier).addV2Badge();
      context.pop();
    }

    ref.read(userSignatureProvider.notifier).setVersionToV2();
    updateSignatureStatus(SigningStatus.signed);
  }
}
