import 'package:em_signer_flutter/pages/dsc_for_organisation/data/repositories/dsc_for_organisation_repository_impl.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/domain/repositories/dsc_for_organisation_repository.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/domain/usecases/get_organization_details_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/organization_details_viewmodel.dart';
import '../viewmodels/organization_details_state.dart';

final organizationRepositoryProvider =
    Provider<AuthorizedSignatoryRepository>((ref) {
  return AuthorizedSignatoryRepositoryImpl();
});

final getOrganizationDetailsUseCaseProvider =
    Provider<GetOrganizationDetailsUseCase>((ref) {
  return GetOrganizationDetailsUseCase(
    ref.watch(organizationRepositoryProvider),
  );
});

final organizationDetailsProvider = StateNotifierProvider<
    OrganizationDetailsViewModel, OrganizationDetailsState>((ref) {
  return OrganizationDetailsViewModel(
    ref.watch(getOrganizationDetailsUseCaseProvider),
  );
});
