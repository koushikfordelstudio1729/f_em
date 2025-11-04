import 'package:em_signer_flutter/pages/profile_page/domain/entities/country_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/departments_entity.dart';

abstract class ProfileDetailsRepository {
 
  Future<String> updateProfileDetails( Map<String, dynamic>? updatedProfileDetails);
  Future<List<CountryEntity>> getCountryList();
    Future<List<DepartmentsEntity>> getDepartmentList();
  
 
}