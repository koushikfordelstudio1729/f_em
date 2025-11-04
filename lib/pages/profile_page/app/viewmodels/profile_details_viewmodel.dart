import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/success_snackbar_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/profile_details_state.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/country_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/profile_details_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/usecases/get_country_list_usecase.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/usecases/get_department_list_usecase.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/usecases/update_profile_details_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileDetailsViewmodel extends StateNotifier<ProfileDetailsState> {
  final ProfileDetailsEntity? profileDetailsEntity;
  final UpdateProfileDetailsUsecase updateProfileDetailsUsecase;
  final GetCountryListUsecase countryListUsecase;
  final GetDepartmentListUsecase departmentListUsecase;

  ProfileDetailsViewmodel(
      this.profileDetailsEntity,
      this.updateProfileDetailsUsecase,
      this.countryListUsecase,
      this.departmentListUsecase)
      : super(ProfileDetailsState(profileDetailsEntity: profileDetailsEntity)) {
    state = state.copyWith(
        updateProfileDetails: this.profileDetailsEntity?.toJson());
    fetchCountryList();
    fetchDepartmentList();
  }

  Future<void> fetchCountryList() async {
    state = state.copyWith(isLoading: true);

    final response = await countryListUsecase.call();
    response
        .map((e) => {
              if (e.countryName == state.profileDetailsEntity!.country)
                {
                  state = state.copyWith(selectedCountry: e),
                  updateProfieDetailsMap('CountryCode', e.countryCode, null)
                }
            })
        .toList();
    state = state.copyWith(countryList: response);
  }

  Future<void> fetchDepartmentList() async {
    state = state.copyWith(isLoading: true);

    final response = await departmentListUsecase.call();
    response
        .map((e) => {
              if (e.departmentName == state.profileDetailsEntity!.department)
                {
                  state = state.copyWith(selectedDeparment: e.departmentName),
                  updateProfieDetailsMap('DepartmentID', e.departmentID, null)
                }
            })
        .toList();
    state = state.copyWith(isLoading: false, departmentList: response);
  }

  void updateEditmode(bool isEditMode, BuildContext context, WidgetRef ref) {
    if (!isEditMode) {
      updateProfileDetails(context, ref);
    } else {
      state = state.copyWith(isEditMode: isEditMode);
    }
  }

  Future<void> updateProfileDetails(BuildContext context, WidgetRef ref) async {
    

    final updatedMap = state.updateProfileDetails;
    if(updatedMap!['Name'].isEmpty){
       const errorSnackbar = ErrorSnackbarWidget(
          message: 'Name can\'t be empty',
          duration: Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
            return;
    }
    
    state = state.copyWith(isLoading: true);

    updatedMap!['MobileNumber'] = updatedMap!['MobileNumber']!.split(' ').last;

    state = state.copyWith(updateProfileDetails: updatedMap);

    final response =
        await updateProfileDetailsUsecase.call(state.updateProfileDetails);

    if (response == 'Success') {
      await ref.read(homePageProvider.notifier).reinitialize(ref);

      // await ref.refresh(homePageProvider);
      Navigator.pop(context);
      state = state.copyWith(isLoading: false);
      const successSnackbar = SuccessSnackbarWidget(
        message: 'Profile Updated Successfully',
        duration: Duration(seconds: 3),
      );

      ScaffoldMessenger.of(context)
          .showSnackBar(successSnackbar.createSnackBar());
      state = state.copyWith(isLoading: false);
    } else {
      const errorSnackbar = ErrorSnackbarWidget(
        message: 'Profile Updation Failed',
        duration: Duration(seconds: 3),
      );

      ScaffoldMessenger.of(context)
          .showSnackBar(errorSnackbar.createSnackBar());

      state = state.copyWith(isLoading: false);
    }
  }

  void updateProfieDetailsMap(String key, dynamic value, BuildContext? context) {
    final updatedMap = state.updateProfileDetails;
    if (key == 'Company') {
      key = 'CompanyName';
    }
    if (key == 'Mobile Number') {
      key = 'MobileNumber';
    }

    updatedMap![key] = value;

    state = state.copyWith(updateProfileDetails: updatedMap);
  }

  void updateCountry(CountryEntity selectedCountry, WidgetRef ref) {
    ref.read(selectedCountryProvider.notifier).state =
        selectedCountry.countryName;
    state = state.copyWith(
      selectedCountry: selectedCountry,
    );
  }

  void updateDepartment(String departmentName, WidgetRef ref) {
    ref.read(selectedDepartmentProvider.notifier).state = departmentName;
    state = state.copyWith(
      selectedDeparment: departmentName,
    );
  }

  void updateProfileImage(String base64ProfileImagae) {
    state = state.copyWith(
      profileImage: base64ProfileImagae,
    );
  }
}
