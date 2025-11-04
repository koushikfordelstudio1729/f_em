
// ignore: prefer_function_declarations_over_variables
import 'package:em_signer_flutter/commons/presenters/providers/api_config_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/centralized_datasource_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/profile_details_state.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/profile_details_viewmodel.dart';
import 'package:em_signer_flutter/pages/profile_page/data/datasources/profile_detials_datasource.dart';
import 'package:em_signer_flutter/pages/profile_page/data/repositories/profile_details_repository_impl.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/profile_details_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/usecases/get_country_list_usecase.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/usecases/get_department_list_usecase.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/usecases/update_profile_details_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final profileDataProvider = StateNotifierProvider<ProfileDetailsViewmodel,ProfileDetailsState>((ref) {
  
  final profileDetailsUsecase = ref.read(profileDetailsUseCaseProvider);
  final countryListUseCase = ref.read(countryListUseCaseProvider);
  final departmentListUsecase = ref.read(departmentListUseCaseProvider);

  ProfileDetailsEntity? profileDetailsEntity = ref.read(profileDetailsProvider);
  return ProfileDetailsViewmodel(profileDetailsEntity,profileDetailsUsecase,countryListUseCase,departmentListUsecase);
});

final profileDetailsUseCaseProvider = Provider((ref)
{
  return UpdateProfileDetailsUsecase(ref.read(profileDetailsRepostoryProvider));
}
);
final countryListUseCaseProvider = Provider((ref)
{
  return GetCountryListUsecase(ref.read(profileDetailsRepostoryProvider));
}
);
final departmentListUseCaseProvider = Provider((ref)
{
  return GetDepartmentListUsecase(ref.read(profileDetailsRepostoryProvider));
}
);
final profileDetailsRepostoryProvider = Provider(
  (ref)
  {
    
    return ProfileDetailsRepositoryImpl(ref.read(profileDetailsDataSourceProvider),ref.read(centralizedDatasourceProvider),ref.read(centralizedLocalStorageProvider),);
  }
);

final profileDetailsDataSourceProvider = Provider(
  (ref)
  {
      final errorHandler = ref.read(errorHandlerProvider);
      final dioClient = ref.read(dioClientProvider);
      return ProfileDetialsDatasource(dioClient,errorHandler);
  }
);

final isProfieEditMode = StateProvider<bool>((ref)=>true);
final selectedCountryProvider = StateProvider<String>((ref)=>'');
final selectedDepartmentProvider = StateProvider<String>((ref)=>'');
final profileDetailsProvider = StateProvider<ProfileDetailsEntity?>((ref) => null);

