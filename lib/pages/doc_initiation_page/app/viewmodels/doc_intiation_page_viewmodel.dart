import 'dart:convert';
import 'dart:io';

import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/viewmodel/envelope_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/envelope_details_form/domain/usecases/check_reference_no_exists_usecase.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/file_size_utils.dart';
import 'package:em_signer_flutter/commons/utils/participant_color_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/commons/utils/services/document_scanner.dart';
import 'package:em_signer_flutter/commons/utils/services/notification_service.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/viewmodels/doc_initiation_page_state.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/company_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_or_group.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participants_group_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/usecases/add_external_participant_usecase.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/usecases/get_all_signers_usecase.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_doc_scanner/flutter_doc_scanner.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class DocInitiationPageViewModel extends StateNotifier<DocInitiationPageState>
    with ResettableNotifier<DocInitiationPageState> {
  final GlobalEnvelopeViewModel _globalEnvelopeViewModel;
  final CheckReferenceNoExistsUsecase _checkRefernceNumberUsecase;
  final GetAllSignersUsecase _getAllSignersUsecase;
  final AddExternalParticipantUsecase _addExternalParticipantUsecase;
  final NotificationService _notificationService;

  DocInitiationPageViewModel(
    this._globalEnvelopeViewModel,
    this._checkRefernceNumberUsecase,
    this._getAllSignersUsecase,
    this._addExternalParticipantUsecase,
    this._notificationService,
  ) : super(const DocInitiationPageState()) {
    print('Creating new DocInitViewModel instance');
  }

  @override
  void dispose() {
    // Clear any resources
    state = const DocInitiationPageState();
    super.dispose();
  }

  @override
  reset() {
    state = const DocInitiationPageState();
  }

  static const double maxSizeInBytes = 15 * 1024 * 1024;
  static const int maxFileCount = 10;
  final Utils _utils = Utils();

  bool get isDocumentLimitReached {
    final existingDocuments =
        _globalEnvelopeViewModel.state.envelope.documents ?? [];
    final int totalSizeInBytes = existingDocuments.fold<int>(
      0,
      (sum, doc) => sum + doc.fileData.length,
    );
    return existingDocuments.length == maxFileCount ||
        totalSizeInBytes == maxSizeInBytes;
  }

  get currentStep => state.currentStep;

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
    if (state.currentStep < state.totalSteps) {
      // Add a small delay to ensure state is properly updated
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void goToPreviousStep() {
    if (state.currentStep > 1) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  void goToLastStep() {
    state = state.copyWith(currentStep: state.totalSteps);
  }

  void updateEnvelopeName(String envelopeName) {
    _globalEnvelopeViewModel.updateEnvelopeName(envelopeName);
  }

  void updateReferenceNumber(String referenceNumber) {
    state = state.copyWith(referenceNumberExists: false);
    _globalEnvelopeViewModel.updateReferenceNumber(referenceNumber);
  }

  Future<void> checkReferenceNumber(String referenceNumber) async {
    state = state.copyWith(isLoading: true);

    try {
      final referenceNumberExists =
          await _checkRefernceNumberUsecase.call(referenceNumber);

      print('Reference number exists: $referenceNumberExists');

      // Ensure state is updated before proceeding
      state = state.copyWith(
        referenceNumberExists: referenceNumberExists,
        isLoading: false,
      );

      // Important: Wait for state to be properly updated
      await Future.microtask(() {});
    } catch (e) {
      state = state.copyWith(
        referenceNumberExists: false,
        isLoading: false,
      );
      print('Error checking reference number: $e');
    }
  }

  bool isCurrentUserAlreadyAdded(WidgetRef ref) {
    final currentUser = ref.read(authProvider).user;
    final addedParticipants =
        _globalEnvelopeViewModel.state.envelope.participants ?? [];
    return addedParticipants
        .any((participant) => participant.email == currentUser!.email);
  }

  // For DocInitiationPageViewModel
  Future<void> getSigners(WidgetRef ref) async {
    try {
      state = state.copyWith(isLoading: true);
      final signers = await _getAllSignersUsecase.call();
      final currentUser = ref.read(authProvider).user;

      final currentUserAlreadyAdded = isCurrentUserAlreadyAdded(ref);

      if (currentUser != null) {
        // Create ME participant entity
        final meParticipant = ParticipantEntity(
          email: currentUser.email,
          name: 'ME',
          subscriberId: currentUser.subscriberId,
          isExternal: false,
          // modeOfSignature: ,
        );

        // Update state with ME user and initialize filtered participants with just ME
        state = state.copyWith(
            currentUser: meParticipant,
            allParticipants: signers,
            filteredParticipants:
                currentUserAlreadyAdded ? [] : [meParticipant]);
      }
    } catch (e) {
      _notificationService.showErrorSnackBar('Failed to fetch signers.');
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  bool isFormValid() {
    return _globalEnvelopeViewModel.state.envelope.name != null &&
        _globalEnvelopeViewModel.state.envelope.name!.isNotEmpty &&
        state.referenceNumberExists == false;
  }

  bool hasParticipants() {
    return (_globalEnvelopeViewModel.state.envelope.participants ?? [])
        .isNotEmpty;
  }

  bool hasDocuments() {
    return _globalEnvelopeViewModel.state.envelope.documents != null &&
        _globalEnvelopeViewModel.state.envelope.documents!.isNotEmpty;
  }

  bool isCurrentStepValid() {
    switch (state.currentStep) {
      case 1:
        return isFormValid();
      case 2:
        return hasDocuments();
      case 3:
        return hasParticipants();
      default:
        return true;
    }
  }

  void _addDocuments(List<EMDocumentEntity> documents) {
    _globalEnvelopeViewModel.addDocuments(documents);
  }

  void removeDocument(EMDocumentEntity document) {
    // Check if the document is in the list of merged documents
    if (_globalEnvelopeViewModel.state.mergedDocuments
        .any((mergedDoc) => mergedDoc.documentId == document.documentId)) {
      // Remove the document from the merged documents list and update hasMergedDocuments flag
      _globalEnvelopeViewModel.removeMergedDocument(document);
    }

    // Remove the document from the envelope
    _globalEnvelopeViewModel.removeDocument(document);
  }

  void _updateDocument(EMDocumentEntity updatedDocument) {
    final updatedDocuments =
        _globalEnvelopeViewModel.state.envelope.documents!.map((doc) {
      return doc.documentId == updatedDocument.documentId
          ? updatedDocument
          : doc;
    }).toList();
    _globalEnvelopeViewModel.updateDocuments(updatedDocuments);
  }

  void _updateProgressForFile(String documentId, double progress) {
    _globalEnvelopeViewModel.updateProgressMap(documentId, progress);
  }

  Future<void> _processPdfs(
      BuildContext context, List<PlatformFile> pickedFiles) async {
    final fileUtils = FileUtils();

    for (PlatformFile pickedFile in pickedFiles) {
      final document = EMDocumentEntity(
        documentId: pickedFile.name,
        title: pickedFile.name,
        status: 'uploading',
        createdDate: DateTime.now(),
        fileData: '',
      );

      _globalEnvelopeViewModel.addDocuments([document]);

      final fileSize = fileUtils.getFileSizeInBytes(pickedFile);
      int bytesRead = 0;
      List<int> fileBytes = [];

      final fileStream = File(pickedFile.path!).openRead();

      await for (final chunk in fileStream) {
        fileBytes.addAll(chunk);
        bytesRead += chunk.length;
      }

      String base64File = base64Encode(fileBytes);

      final updatedDocument = document.copyWith(
        status: 'uploaded',
        fileData: base64File,
      );

      final updatedDocuments =
          _globalEnvelopeViewModel.state.envelope.documents!.map((doc) {
        return doc.documentId == updatedDocument.documentId
            ? updatedDocument
            : doc;
      }).toList();

      _globalEnvelopeViewModel.updateDocuments(updatedDocuments);
    }
    state = state.copyWith();
  }

  void pickAndProcessDocuments(BuildContext context) async {
    try {
      List<PlatformFile> pickedFiles = await _utils.pickDocumentsFromDevice();
      if (pickedFiles.isEmpty) return;
      await _processPdfs(context, pickedFiles);
    } catch (e) {
      _notificationService.showWarningSnackBar(
        'Maximum 15 MB of files can be uploaded.',
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 80),
      );
    }
  }

  void pickAndProcessImages(BuildContext context) async {
    List<XFile> pickedImages = await _utils.pickImages();
    if (pickedImages.isEmpty) return;

    File pdfFile = await _utils.imagesToPdf(pickedImages);
    PlatformFile pdfPlatformFile = PlatformFile(
      name: pdfFile.path.split('/').last,
      size: await pdfFile.length(),
      path: pdfFile.path,
    );

    await _processPdfs(context, [pdfPlatformFile]);
  }

  void selectCompany(CompanyEntity company) {
    state = state.copyWith(selectedCompany: company);
  }

  void addParticipants(
      ParticipantRole role, List<ParticipantEntity> participants) {
    final updatedParticipants = participants.map((participant) {
      if (participant == participants.last) {
        return participant.copyWith(role: role);
      }
      return participant;
    }).toList();
    state = state.copyWith(
        selectedParticipants: updatedParticipants, filteredParticipants: []);
  }

  void replaceDummyParticipant(
      ParticipantEntity newParticipant, WidgetRef ref) {
    final globalEnvelopeState = ref.read(globalEnvelopeProvider);
    final isDraft = globalEnvelopeState.isDraft;

    if (!isDraft) return; // Only process in draft mode

    final existingParticipants =
        _globalEnvelopeViewModel.state.envelope.participants ?? [];

    // Find the first dummy participant to replace
    final dummyParticipantIndex = existingParticipants
        .indexWhere((p) => p.name?.startsWith('Signatory') ?? false);

    if (dummyParticipantIndex >= 0) {
      // Get the dummy participant to preserve its role and other attributes
      final dummyParticipant = existingParticipants[dummyParticipantIndex];

      final colorSet =
          ParticipantColorManager.getColorSetForIndex(dummyParticipantIndex);

      final updatedParticipant = newParticipant.copyWith(
        role: dummyParticipant.role,
        signingFlowType: dummyParticipant.signingFlowType,
        backgroundColor: colorSet.background, // Apply color
        borderColor: colorSet.border, // Apply color
      );

      // Create a new list with the dummy replaced by the real participant
      final updatedParticipants =
          List<ParticipantEntity>.from(existingParticipants);
      updatedParticipants[dummyParticipantIndex] = updatedParticipant;

      // Update the envelope with the new list
      _globalEnvelopeViewModel.updateParticipants(updatedParticipants);

      // Also update the draggable elements in the preview state
      final documentPreviewViewModel =
          ref.read(documentPreviewPageProvider.notifier);
      final draggableElements =
          documentPreviewViewModel.state.draggableElements;

      // Update all draggable elements that reference the dummy participant
      final updatedDraggableElements = draggableElements.map((element) {
        // Check if this element is assigned to the dummy participant
        if (element.participant!.subscriberId ==
            dummyParticipant.subscriberId) {
          // Replace with the new participant
          return element.copyWith(participant: updatedParticipant);
        }
        return element;
      }).toList();

      // Update the preview state with the new draggable elements
      documentPreviewViewModel
          .updateDraggableElements(updatedDraggableElements);
    }
  }

  void addGroupParticipants(List<ParticipantEntity> participants) {
    state = state.copyWith(
      newGroup: state.newGroup.copyWith(participants: participants),
    );
  }

  void updateGroupName(String name) {
    state = state.copyWith(
      newGroup: state.newGroup.copyWith(groupName: name),
    );
  }

  bool isGroupNextEnabled() {
    return state.newGroup.groupName?.isNotEmpty ?? false;
  }

  bool isCreateGroupEnabled() {
    return state.newGroup.participants.length > 1;
  }

  void addGroupToEnvelope(
      ParticipantRole selectedRole, WorkflowType selectedWorkflowType) {
    final updatedParticipants = state.newGroup.participants.map((participant) {
      return participant.copyWith(role: selectedRole);
    }).toList();

    final newGroup = state.newGroup.copyWith(
      participants: updatedParticipants,
      workflowtype: selectedWorkflowType,
      role: selectedRole,
    );

    _globalEnvelopeViewModel.addGroup(newGroup);

    state = state.copyWith(
      newGroup: const ParticipantsGroupEntity(groupName: '', participants: []),
    );
  }

  void toggleGroupParticipantSelection(ParticipantEntity participant) {
    final currentParticipants = state.newGroup.participants;
    if (currentParticipants.contains(participant)) {
      final updatedParticipants =
          currentParticipants.where((p) => p != participant).toList();
      state = state.copyWith(
        newGroup: state.newGroup.copyWith(participants: updatedParticipants),
      );
    } else {
      final updatedParticipants = [...currentParticipants, participant];
      state = state.copyWith(
        newGroup: state.newGroup.copyWith(participants: updatedParticipants),
      );
    }
  }

  void toggleParticipantSelection(ParticipantEntity participant) {
    final currentParticipants = state.selectedParticipants ?? [];
    final isAlreadySelected = currentParticipants.any((selected) =>
        selected.email?.toLowerCase() == participant.email?.toLowerCase());

    print('isAlreadySelected: $isAlreadySelected');
    if (isAlreadySelected) {
      final updatedParticipants = currentParticipants
          .where(
              (p) => p.email?.toLowerCase() != participant.email?.toLowerCase())
          .toList();
      state = state.copyWith(selectedParticipants: updatedParticipants);
    } else {
      final updatedParticipants = [...currentParticipants, participant];
      state = state.copyWith(selectedParticipants: updatedParticipants);
    }
  }

  void clearFilteredParticipants() {
    // Instead of clearing to an empty list, reset to show just the ME user
    state = state.copyWith(filteredParticipants: []);
  }

  void searchParticipants(ParticipantRole? role, String query, WidgetRef ref) {
    // Always include ME user at the top regardless of search query
    if (query.length < 4) {
      state = state.copyWith(
          filteredParticipants:
              isCurrentUserAlreadyAdded(ref) ? [] : [state.currentUser]);
      return;
    }

    final existingParticipants =
        _globalEnvelopeViewModel.state.envelope.participants ?? [];
    final groupParticipants = _globalEnvelopeViewModel.state.envelope.groups
            ?.expand((group) => group.participants)
            .toList() ??
        [];

    final allExistingParticipants = [
      ...existingParticipants,
      ...groupParticipants
    ];

    final filtered = state.allParticipants?.where((participant) {
      final nameLower = participant.name?.toLowerCase() ?? '';
      final emailLower = participant.email?.toLowerCase() ?? '';
      final queryLower = query.toLowerCase();
      // final roleQuery = role.toLowerCase();

      // Skip the current user in the filtered list since we'll add it manually at the top
      if (participant.email == state.currentUser.email) {
        return false;
      }

      final isAlreadyAdded = allExistingParticipants.any(
        (existing) =>
            existing.email?.toLowerCase() == participant.email?.toLowerCase(),
      );
      // if (role == ParticipantRole.signer) {
      //   participant = participant.copyWith(role: ParticipantRole.signer);
      // }else{
      //   participant = participant.copyWith(role: ParticipantRole.reviewer);
      // }
      participant = participant.copyWith(role: role);

      return (nameLower.contains(queryLower) ||
              emailLower.contains(queryLower)) &&
          !isAlreadyAdded;
    }).toList();

    // Create a new list with ME at the top, followed by filtered results
    final result = isCurrentUserAlreadyAdded(ref)
        ? <ParticipantEntity>[]
        : <ParticipantEntity>[state.currentUser];

    if (filtered != null && filtered.isNotEmpty) {
      result.addAll(filtered);
    }

    state = state.copyWith(filteredParticipants: result);
  }

  // void addParticipantsDetailsToEnvelope(
  //     WorkflowType selectedSigningFlowType, WidgetRef ref) {
  //   final globalEnvelopeState = ref.read(globalEnvelopeProvider);
  //   final isDraft = globalEnvelopeState.isDraft;

  //   final selectedParticipants = state.selectedParticipants ?? [];

  //   if (isDraft) {
  //     // In draft mode, try to replace dummy participants first
  //     for (final participant in selectedParticipants) {
  //       replaceDummyParticipant(participant, ref);
  //     }
  //   } else {
  //     // Standard behavior for non-draft mode
  //     final updatedParticipants = selectedParticipants.map((participant) {
  //       return participant.copyWith(
  //         signingFlowType: selectedSigningFlowType,
  //       );
  //     }).toList();

  //     _globalEnvelopeViewModel.addParticipants(updatedParticipants);
  //   }

  //   state = state.copyWith(
  //     selectedCompany: null,
  //     selectedParticipants: [],
  //   );
  // }

  void addParticipantsDetailsToEnvelope(WorkflowType selectedSigningFlowType,
      ParticipantRole selectedRole, WidgetRef ref) {
    final globalEnvelopeState = ref.read(globalEnvelopeProvider);
    final isDraft = globalEnvelopeState.isDraft;

    final selectedParticipants = state.selectedParticipants ?? [];
    if (selectedParticipants.isEmpty) return;

    if (isDraft) {
      // Get the existing dummy participants
      final dummyParticipants = globalEnvelopeState.envelope.participants
              ?.where((p) => p.name?.startsWith('Signatory') ?? false)
              .toList() ??
          [];

      // Check if we have any dummy participants left to replace
      if (dummyParticipants.isNotEmpty) {
        // Replace as many dummy participants as we can
        for (int i = 0; i < selectedParticipants.length; i++) {
          if (i < dummyParticipants.length) {
            // We still have dummies to replace
            replaceDummyParticipant(selectedParticipants[i], ref);
          } else {
            // We've replaced all dummies, now just add the rest as new participants
            final remainingParticipants = selectedParticipants.sublist(i);
            final updatedRemainingParticipants = remainingParticipants.map((p) {
              return p.copyWith(
                  signingFlowType: selectedSigningFlowType, role: selectedRole);
            }).toList();

            _globalEnvelopeViewModel
                .addParticipants(updatedRemainingParticipants);
            break;
          }
        }
      } else {
        // No dummy participants to replace, just add new ones
        final updatedParticipants = selectedParticipants.map((participant) {
          return participant.copyWith(
            signingFlowType: selectedSigningFlowType,
            role: selectedRole,
          );
        }).toList();

        _globalEnvelopeViewModel.addParticipants(updatedParticipants);
      }
    } else {
      // Standard behavior for non-draft mode
      final updatedParticipants = selectedParticipants.map((participant) {
        return participant.copyWith(
          signingFlowType: selectedSigningFlowType,
          role: selectedRole,
        );
      }).toList();

      _globalEnvelopeViewModel.addParticipants(updatedParticipants);
    }

    state = state.copyWith(
      selectedCompany: null,
      selectedParticipants: [],
    );
  }

  void removeParticipantFromEnvelope(
      ParticipantEntity participant, WidgetRef ref) {
    final globalEnvelopeState = _globalEnvelopeViewModel.state;

    if (globalEnvelopeState.isDraft &&
        !participant.name!.startsWith('Signatory')) {
      // For drafts with real participants, handle reverting to dummy participant here
      // instead of calling another method that would call back to this one
      handleRevertToDummyParticipant(participant, ref);
    } else {
      // For non-drafts or dummy participants, just remove normally
      _globalEnvelopeViewModel.removeParticipant(participant);
    }
  }

  void handleRevertToDummyParticipant(
      ParticipantEntity participant, WidgetRef ref) {
    final globalEnvelopeState = _globalEnvelopeViewModel.state;
    final dummyParticipants = globalEnvelopeState.emptyDraftParticipants;

    // If there are no dummy participants available, just remove the participant
    if (dummyParticipants.isEmpty) {
      _globalEnvelopeViewModel.removeParticipant(participant);
      return;
    }

    // Get the first available dummy participant
    final dummyParticipant = dummyParticipants.first;

    // Create an updated dummy participant maintaining position and color
    final existingParticipants =
        _globalEnvelopeViewModel.state.envelope.participants ?? [];
    final index = existingParticipants.indexOf(participant);

    if (index < 0) {
      // If participant not found, just remove normally
      _globalEnvelopeViewModel.removeParticipant(participant);
      return;
    }

    final colorSet = ParticipantColorManager.getColorSetForIndex(index);

    final updatedDummyParticipant = dummyParticipant.copyWith(
      role: participant.role,
      signingFlowType: participant.signingFlowType,
      backgroundColor: colorSet.background,
      borderColor: colorSet.border,
    );

    // Replace the participant with the dummy participant
    final updatedParticipants =
        List<ParticipantEntity>.from(existingParticipants);
    updatedParticipants[index] = updatedDummyParticipant;

    // Update the envelope participants
    _globalEnvelopeViewModel.updateParticipants(updatedParticipants);

    // Get draggable elements and update the participant reference
    final documentPreviewViewModel =
        ref.read(documentPreviewPageProvider.notifier);
    final draggableElements = documentPreviewViewModel.state.draggableElements;

    // Update all elements that reference this participant
    final updatedElements = draggableElements.map((element) {
      if (element.participant!.email == participant.email) {
        return element.copyWith(participant: updatedDummyParticipant);
      }
      return element;
    }).toList();

    documentPreviewViewModel.updateDraggableElements(updatedElements);

    // Update the emptyDraftParticipants by removing the used dummy
    final updatedDummyList = List<ParticipantEntity>.from(dummyParticipants);
    updatedDummyList.remove(dummyParticipant);

    // Store the updated dummy participants list in state
    _globalEnvelopeViewModel.updateEmptyDraftParticipants(updatedDummyList);
  }

  void removeGroupFromEnvelope(ParticipantsGroupEntity group) {
    _globalEnvelopeViewModel.removeGroup(group);
  }

  List<ParticipantOrGroup> combineParticipantsAndGroups() {
    final participants = _globalEnvelopeViewModel.state.envelope.participants
            ?.map(
              (participant) => ParticipantOrGroup.participant(participant),
            )
            .toList() ??
        [];

    final groups = _globalEnvelopeViewModel.state.envelope.groups
            ?.map(
              (group) => ParticipantOrGroup.group(group),
            )
            .toList() ??
        [];

    return [...participants, ...groups];
  }

  void reorderParticipantsOrGroups(int oldIndex, int newIndex) {
    final combinedList = combineParticipantsAndGroups();

    if (newIndex > oldIndex) {
      newIndex -= 1;
    }

    final item = combinedList.removeAt(oldIndex);
    combinedList.insert(newIndex, item);

    final updatedParticipants = combinedList
        .where((element) => element.type == ParticipantOrGroupType.participant)
        .map((element) => element.participant!)
        .toList();

    final updatedGroups = combinedList
        .where((element) => element.type == ParticipantOrGroupType.group)
        .map((element) => element.group!)
        .toList();

    _globalEnvelopeViewModel.updateParticipants(updatedParticipants);
    _globalEnvelopeViewModel.updateGroups(updatedGroups);
  }

  bool canAddExternalParticipant(String name, String email) {
    return name.isNotEmpty &&
        EmailValidator.isValid(email) &&
        !state.externalParticipantExists;
  }

  void resetExternalParticipantExists() {
    state = state.copyWith(externalParticipantExists: false);
  }

  Future<bool> addExternalParticipant(
    String name,
    String email,
    ParticipantRole role,
    WorkflowType workflowType,
    bool addToGroup,
    BuildContext context,
    WidgetRef ref,
  ) async {
    final newParticipant = ParticipantEntity(
      name: name,
      email: email,
      role: role,
      isExternal: true,
    );

    try {
      state = state.copyWith(isLoading: true);
      final response =
          await _addExternalParticipantUsecase.call(newParticipant);

      print('response: $response');

      if (response) {
        await getSigners(ref);
        final updatedParticipant = state.allParticipants?.firstWhere(
          (signer) => signer.email == newParticipant.email,
          orElse: () => newParticipant, // Returns null if not found
        );

        print('updatedParticipant: $updatedParticipant');

        if (updatedParticipant != null) {
          if (addToGroup) {
            final participants = state.newGroup.participants;

            state = state.copyWith(
              newGroup: state.newGroup.copyWith(
                participants: [...participants, updatedParticipant],
              ),
            );
          } else {
            final participants = state.selectedParticipants ?? [];
            state = state.copyWith(
              selectedParticipants: [...participants, updatedParticipant],
            );
          }
        } else {
          // Handle case where the participant is not found
          ScaffoldMessenger.of(context).showSnackBar(
            const ErrorSnackbarWidget(
              message: 'Participant could not be verified in updated list',
              isDismissible: true,
            ).createSnackBar(),
          );
          return false;
        }

        return true;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const ErrorSnackbarWidget(
            message: 'Error adding adhoc user',
            isDismissible: true,
          ).createSnackBar(),
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(externalParticipantExists: true);
      return false;
    } finally {
      // getSigners();
      state = state.copyWith(isLoading: false);
    }
  }

  void resetToFirstStep() {
    state = state.copyWith(currentStep: 1);
  }

  Future<bool> uploadDocuments() async {
    state = state.copyWith(isLoading: true);

    try {
      return await _globalEnvelopeViewModel.uploadDocuments();
    } on CustomException catch (e) {
      _notificationService.showErrorSnackBar(e.message);
      return false;
    } catch (e) {
      _notificationService.showErrorSnackBar(e.toString());
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // for scan document
  Future<void> scanAndProcessDocument(
    BuildContext context, {
    double maxSizeMB = FileUtils.maxSizeInMB,
  }) async {
    try {
      _notificationService.showDownloadingSnackBar('Initializing scanner...');

      final result = await FlutterDocScanner().getScanDocuments(page: 100);

      // Hide the loading indicator
      ScaffoldMessenger.of(context).hideCurrentSnackBar();

      print('scanned result is $result'); // Keep this for debugging

      if (result == null) {
        _notificationService.showInfoSnackBar('No document was scanned.');
        return;
      }

      File pdfFile;

      // Handle platform-specific results
      if (Platform.isIOS) {
        // iOS returns images that need to be converted to PDF
        if (result is List && result.isNotEmpty) {
          // Convert the paths to XFile objects
          List<XFile> images = [];
          for (var item in result) {
            if (item is String) {
              // Compress the image before adding it
              final compressedImage = await _compressImage(item);
              images.add(XFile(compressedImage.path));
            } else if (item is File) {
              // Compress the image before adding it
              final compressedImage = await _compressImage(item.path);
              images.add(XFile(compressedImage.path));
            }
          }

          if (images.isEmpty) {
            _notificationService.showInfoSnackBar('No images were scanned.');
            return;
          }

          // Convert images to PDF
          // _notificationService
          //     .showDownloadingSnackBar('Converting images to PDF...');
          pdfFile = await _utils.imagesToPdf(images);
        } else {
          _notificationService.showInfoSnackBar('Invalid scan result format.');
          return;
        }
      } else {
        // Android returns PDF directly
        String? pdfUri;

        // Check if result is a Map
        if (result is Map) {
          pdfUri = result['pdfUri']?.toString();
        }
        // Check if result is a List
        else if (result is List && result.isNotEmpty) {
          var item = result[0];
          if (item is String) {
            pdfUri = item;
          } else if (item is File) {
            pdfUri = item.path;
          }
        }

        if (pdfUri == null) {
          _notificationService.showInfoSnackBar('No document was scanned.');
          return;
        }

        // Convert URI to file path if needed
        final pdfFilePath = pdfUri.startsWith('file://')
            ? Uri.parse(pdfUri).toFilePath()
            : pdfUri;

        pdfFile = File(pdfFilePath);
      }

      // Verify the file exists
      if (!await pdfFile.exists()) {
        throw Exception('PDF file does not exist');
      }

      // Check file size and display it
      final int fileSize = await pdfFile.length();
      final String readableSize = FileUtils.formatFileSize(fileSize);

      // Display the file size information
      // _notificationService.showInfoSnackBar(
      //   'Document processed successfully.',
      //   duration: const Duration(seconds: 3),
      // );

      // Check if file size is within limits
      if (!FileUtils.isFileSizeValidForFile(pdfFile, maxMB: maxSizeMB)) {
        _notificationService.showWarningSnackBar(
          'The file ${FileUtils.getFileName(pdfFile.path)} exceeds the maximum size of $maxSizeMB MB.\n'
          'Current size: $readableSize',
          duration: const Duration(seconds: 5),
        );
        return;
      }

      // Convert the File to PlatformFile
      final platformFile = PlatformFile(
        name: FileUtils.getFileName(pdfFile.path),
        size: fileSize,
        path: pdfFile.path,
      );

      // Now, process this PlatformFile to the envelope
      await _processPdfs(context, [platformFile]);

      _notificationService
          .showSuccessSnackBar('Document successfully added to envelope');
    } catch (e, stackTrace) {
      print('Error in scanAndProcessDocument: $e');
      print('Stack trace: $stackTrace');
      _notificationService.showErrorSnackBar(
        'Error processing scanned document: ${e.toString().split('\n')[0]}',
      );
    }
  }

// Helper method to compress images
  Future<XFile> _compressImage(String imagePath) async {
    // Use the flutter_image_compress package
    final File imageFile = File(imagePath);
    final directory = await getTemporaryDirectory();

    // Create a proper filename with jpg extension regardless of input format
    final fileName = path.basenameWithoutExtension(imagePath) + '.jpg';
    final targetPath = '${directory.path}/$fileName';

    // Compress with quality set to 75 and convert to jpg
    final result = await FlutterImageCompress.compressAndGetFile(
      imageFile.absolute.path,
      targetPath,
      quality: 75,
      format: CompressFormat.jpeg,
      // You can lower these values for even smaller files
      minWidth: 1500,
      minHeight: 1500,
    );

    if (result == null) {
      throw Exception('Failed to compress image');
    }

    return result;
  }
}
