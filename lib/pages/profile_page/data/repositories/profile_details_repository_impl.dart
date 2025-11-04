import 'package:em_signer_flutter/commons/data/datasources/centralized_datasource.dart';
import 'package:em_signer_flutter/commons/data/models/user_model.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:em_signer_flutter/pages/profile_page/data/datasources/profile_detials_datasource.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/country_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/departments_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/profile_details_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/repositories/profile_details_repositories.dart';

class ProfileDetailsRepositoryImpl extends ProfileDetailsRepository {

  final ProfileDetialsDatasource _profileDetialsDatasource;
  final CentralizedDatasource centralizedDatasource;
  final CentralizedLocalStorageService localStorageService;
  ProfileDetailsRepositoryImpl(this._profileDetialsDatasource,this.centralizedDatasource,this.localStorageService);
 static const String userStorageKey = 'user_profile';
  @override
  Future<String> updateProfileDetails( Map<String, dynamic>? updatedProfileDetails) async{
   final result =await _profileDetialsDatasource.updateProfileDetails(updatedProfileDetails);


  //get the token stored 
    final localUserJson = await localStorageService.getData(userStorageKey);

    final localUserModel =  UserModel.fromJson(Map<String, dynamic>.from(localUserJson));
    final tokenModel=localUserModel.token!;

  //fetch the updated userproifle
    final userModel = await centralizedDatasource.getUserProfile();

    //save the token and updated userprofile
    final updatedUserModel = userModel.copyWith(token: tokenModel);
    await localStorageService.saveData( userStorageKey, updatedUserModel.toJson());

  
  return result;

  
  }

  @override
  Future<List<CountryEntity>> getCountryList() async {
    final countryListResponse = await _profileDetialsDatasource.fetchCountryList();
    return countryListResponse.map((e)=>e.toEntity()).toList();
    
  }

  @override
  Future<List<DepartmentsEntity>> getDepartmentList() async {
   final departmentListResponse = await _profileDetialsDatasource.fetchDepartmentList();
    return departmentListResponse.map((e)=>e.toEntity()).toList();
  }
  

  

}