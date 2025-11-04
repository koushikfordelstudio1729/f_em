
import 'package:em_signer_flutter/pages/dsc_for_organisation/domain/entities/dsc_for_organisation_entity.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/domain/repositories/dsc_for_organisation_repository.dart';

class AuthorizedSignatoryRepositoryImpl
    implements AuthorizedSignatoryRepository {
  @override
  Future<OrganizationEntity> getOrganizationDetails() async {
    // Simulating API call delay
    await Future.delayed(const Duration(seconds: 1));

    return OrganizationEntity(
      gstin: '',
      isGstExempted: true,
      organizationType: 'Government/PSU',
      organizationName: 'Wireless Communication',
      pan: 'AAACF1234D',
      postalCode: '560010',
      addressLine1: '42, 1st Floor, FreshDairy Foods Pvt. Ltd.',
      addressLine2: 'Milk Colony Main Road, Rajajinagar',
      state: 'Karnataka',
      city: 'Bengaluru',
      country: 'India',
      incorporationDate: DateTime(2022, 8, 14),
      classType: '', // Provide appropriate value
      userType: '', // Provide appropriate value
      isEnrolledWithEMudhra: false, // Provide appropriate value
    );
  }
}
