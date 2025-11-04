import 'package:em_signer_flutter/pages/dsc_for_organisation/domain/entities/dsc_for_organisation_entity.dart';

abstract class AuthorizedSignatoryRepository {
  Future<OrganizationEntity> getOrganizationDetails();
}
