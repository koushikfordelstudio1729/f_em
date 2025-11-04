import '../entities/dsc_for_organisation_entity.dart';
import '../repositories/dsc_for_organisation_repository.dart';

class GetOrganizationDetailsUseCase {
  final AuthorizedSignatoryRepository repository;

  GetOrganizationDetailsUseCase(this.repository);

  Future<OrganizationEntity> call() async {
    return await repository.getOrganizationDetails();
  }
}
