import 'package:em_signer_flutter/pages/profile_page/domain/entities/country_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/departments_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/profile_details_entity.dart';

class ProfileDetailsState {

  final ProfileDetailsEntity? profileDetailsEntity;
  final bool isEditMode;
  final bool isLoading;
  final Map<String, dynamic>? updateProfileDetails;
  final List<CountryEntity>? countryList;
  final List<DepartmentsEntity>? departmentList;
  final CountryEntity? selectedCountry;
  final String? selectedDeparment;
  String profileImage;
ProfileDetailsState({ this.selectedDeparment , this.profileDetailsEntity,this.isEditMode=false,this.isLoading=false,this.updateProfileDetails,this.countryList,this.selectedCountry, this.profileImage='',this.departmentList});

  ProfileDetailsState copyWith(
    {
      ProfileDetailsEntity? profileDetailsEntity,
       bool? isEditMode,
       bool? isLoading,
       Map<String, dynamic>? updateProfileDetails,
       List<CountryEntity>? countryList,
      CountryEntity? selectedCountry,
      String? profileImage ,
      List<DepartmentsEntity>? departmentList,
       String? selectedDeparment


    }
  )
  {
    return ProfileDetailsState(
      profileDetailsEntity: profileDetailsEntity??this.profileDetailsEntity,
      isEditMode: isEditMode??this.isEditMode,
      isLoading: isLoading??this.isLoading,
      updateProfileDetails: updateProfileDetails??this.updateProfileDetails,
      countryList: countryList??this.countryList,
      selectedCountry: selectedCountry??this.selectedCountry,
      profileImage: profileImage??this.profileImage,
      departmentList: departmentList??this.departmentList,
      selectedDeparment: selectedDeparment??this.selectedDeparment
    );
  }

  

}