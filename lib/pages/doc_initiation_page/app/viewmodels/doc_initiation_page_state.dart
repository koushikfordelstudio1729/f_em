import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_page.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/envelope_details_page.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/upload_documents_page.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/company_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participants_group_entity.dart';
import 'package:flutter/material.dart';

class DocInitiationPageState {
  final List<PageData> pages;
  final int currentStep;
  final int totalSteps;
  final CompanyEntity? selectedCompany;
  final List<ParticipantEntity>? selectedParticipants;
  final ParticipantsGroupEntity newGroup;
  final List<ParticipantEntity>? allParticipants;
  final List<ParticipantEntity>? filteredParticipants;
  final bool referenceNumberExists;
  final bool isLoading;
  final bool externalParticipantExists;
  final ParticipantEntity currentUser;

  const DocInitiationPageState({
    this.pages = const [
      PageData(title: 'Envelope details', widget: EnvelopeDetailsPage()),
      PageData(title: 'Upload documents', widget: UploadDocumentsPage()),
      PageData(title: 'Add participants', widget: AddParticipantsPage()),
    ],
    this.currentStep = 1,
    this.totalSteps = 3,
    this.selectedCompany,
    this.selectedParticipants,
    this.newGroup = const ParticipantsGroupEntity(
      groupName: '',
      participants: [],
    ),
    this.allParticipants,
    this.filteredParticipants,
    this.referenceNumberExists = false,
    this.isLoading = false,
    this.externalParticipantExists = false,
    this.currentUser = const ParticipantEntity(),
  });

  DocInitiationPageState copyWith({
    int? currentStep,
    CompanyEntity? selectedCompany,
    List<ParticipantEntity>? selectedParticipants,
    ParticipantsGroupEntity? newGroup,
    List<ParticipantEntity>? allParticipants,
    List<ParticipantEntity>? filteredParticipants,
    bool? referenceNumberExists,
    bool? isLoading,
    bool? externalParticipantExists,
    ParticipantEntity? currentUser,
  }) {
    return DocInitiationPageState(
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps,
      selectedCompany: selectedCompany ?? this.selectedCompany,
      selectedParticipants: selectedParticipants ?? this.selectedParticipants,
      newGroup: newGroup ?? this.newGroup,
      allParticipants: allParticipants ?? this.allParticipants,
      filteredParticipants: filteredParticipants ?? this.filteredParticipants,
      referenceNumberExists:
          referenceNumberExists ?? this.referenceNumberExists,
      isLoading: isLoading ?? this.isLoading,
      externalParticipantExists:
          externalParticipantExists ?? this.externalParticipantExists,
      currentUser: currentUser ?? this.currentUser,
    );
  }

  @override
  String toString() {
    return 'DocInitiationPageState(pages: $pages, currentStep: $currentStep, totalSteps: $totalSteps, referenceNumberExists: $referenceNumberExists, isLoading: $isLoading, externalParticipantExists: $externalParticipantExists,)';
  }
}

class PageData {
  final String title;
  final Widget widget;

  const PageData({required this.title, required this.widget});
}
