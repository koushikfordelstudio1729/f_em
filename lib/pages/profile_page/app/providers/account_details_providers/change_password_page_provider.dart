import 'package:em_signer_flutter/commons/domain/usecases/change_password_usecase.dart';
import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/account_details_viewmodels/change_password_state.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/account_details_viewmodels/change_password_validation_viewmodel.dart';
import 'package:em_signer_flutter/pages/profile_page/data/datasources/change_password_datasoruce.dart';
import 'package:em_signer_flutter/pages/profile_page/data/repositories/change_password_Repository_Impl.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/usecases/get_password_setttings_usecase.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final changePasswordTextfieldProvider = StateNotifierProvider<ChangePasswordValidationViewmodel,ChangePasswordState>((ref) {
  final changePasswordUsecaseProvider = ref.read(changePasswordUsecase);
  final getPasswordSettingUsecaseProvider = ref.read(getPasswordSettingUsecase);
  return ChangePasswordValidationViewmodel(getPasswordSettingUsecaseProvider,changePasswordUsecaseProvider);
},);


final changePasswordDatasoruceProvider = Provider((ref){
  final errorHandler = ref.read(errorHandlerProvider);
  final dioClient = ref.read(dioClientProvider);
  return ChangePasswordDatasoruce(dioClient, errorHandler);

});

final changePassworRepositoryProvider = Provider((ref){
  return ChangePasswordRepositoryImpl(ref.read(changePasswordDatasoruceProvider));
});

final getPasswordSettingUsecase = Provider((ref){
  return GetPasswordSettingUsecase(ref.read(changePassworRepositoryProvider));
}
);


final changePasswordUsecase = Provider((ref){
  return ChangePasswordUsecase(ref.read(changePassworRepositoryProvider));
}
);