import 'package:em_signer_flutter/commons/domain/entities/kyc_application_entity.dart';

class KycApplicationState {
  final bool isLoading;
  final List<KycApplicationEntity>? applications;
  final Set<String> expandedSectionIds;
  final int selectedTabIndex;
  final bool isDocumentSigned;
  final bool isPasswordSet;

  KycApplicationState({
    this.isLoading = false,
    this.applications = const [],
    this.expandedSectionIds = const {},
    this.selectedTabIndex = 1,
    this.isDocumentSigned = false,
    this.isPasswordSet = false,
  });

  KycApplicationState copyWith({
    bool? isLoading,
    List<KycApplicationEntity>? applications,
    Set<String>? expandedSectionIds,
    int? selectedTabIndex,
    bool? isDocumentSigned,
    bool? isPasswordSet,
    bool? showSuccessDialog,
    String? passwordError,
  }) {
    return KycApplicationState(
      isLoading: isLoading ?? this.isLoading,
      applications: applications ?? this.applications,
      expandedSectionIds: expandedSectionIds ?? this.expandedSectionIds,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      isDocumentSigned: isDocumentSigned ?? this.isDocumentSigned,
      isPasswordSet: isPasswordSet ?? this.isPasswordSet,
    );
  }
}
