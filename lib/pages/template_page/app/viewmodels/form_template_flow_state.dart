import 'package:em_signer_flutter/commons/components/envelope/domain/entities/uploaded_document_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/viewmodels/doc_initiation_page_state.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/form_template_widgets/form_template_assign_participants_page.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/form_template_widgets/form_template_details_page.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/form_template_widgets/form_template_upload_documents_page.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';

class FormTemplateFlowState {
  final TemplateEntity? currentTemplate;
  final List<PageData> formTemplatePages;
  final bool isLoading;
  final int currentStep;
  final int totalSteps;
  final List<EMDocumentEntity> documents;
  final Map<String, double> progressMap;
  final String envelopeName;
  final String referenceNumber;
  final String? emailIdPreference;
  final List<UploadedDocumentEntity> uploadedDocuments;
  // final bool referenceNumberExists;

  const FormTemplateFlowState({
    this.formTemplatePages = const [
      PageData(title: 'Envelope details', widget: FormTemplateDetailsPage()),
      PageData(
          title: 'Upload documents', widget: FormTemplateUploadDocumentsPage()),
      PageData(
          title: 'Add participants',
          widget: FormTemplateAssignParticipantsPage()),
    ],
    this.currentStep = 1,
    this.totalSteps = 3,
    this.currentTemplate,
    this.isLoading = false,
    this.documents = const [],
    this.progressMap = const {},
    this.envelopeName = '',
    this.referenceNumber = '',
    this.emailIdPreference,
    this.uploadedDocuments = const [],
    // this.referenceNumberExists = false,
  });

  FormTemplateFlowState copyWith({
    int? currentStep,
    int? totalSteps,
    TemplateEntity? currentTemplate,
    bool? isLoading,
    List<EMDocumentEntity>? documents,
    Map<String, double>? progressMap,
    String? envelopeName,
    String? referenceNumber,
    String? emailIdPreference,
    List<UploadedDocumentEntity>? uploadedDocuments,
    // bool? referenceNumberExists,
  }) {
    return FormTemplateFlowState(
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps ?? this.totalSteps,
      currentTemplate: currentTemplate ?? this.currentTemplate,
      isLoading: this.isLoading,
      documents: documents ?? this.documents,
      progressMap: progressMap ?? this.progressMap,
      envelopeName: envelopeName ?? this.envelopeName,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      emailIdPreference: emailIdPreference ?? this.emailIdPreference,
      uploadedDocuments: uploadedDocuments ?? this.uploadedDocuments,
      // referenceNumberExists:
          // referenceNumberExists ?? this.referenceNumberExists,
    );
  }
}
