import 'package:em_signer_flutter/pages/login_page/app/view_models/change_password_viewmodel.dart';
import 'package:em_signer_flutter/pages/login_page/app/view_models/change_while_loginpassword_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/presenters/providers/dio_provider.dart';
import '../../../../commons/presenters/providers/error_handler_provider.dart';
import '../../../profile_page/data/datasources/change_password_datasoruce.dart';
import '../../../profile_page/data/repositories/change_password_Repository_Impl.dart';
import '../../../profile_page/domain/usecases/get_password_setttings_usecase.dart';
import '../../domain/usecases/change_password_while_login_usecase.dart';

final changePasswordTextfieldProvider = StateNotifierProvider<ChangePasswordWhileLoginViewmodel,ChangeWhileLoginpasswordState>((ref) {
  final changePasswordUsecaseProvider = ref.read(changePasswordUsecase);
  final getPasswordSettingUsecaseProvider = ref.read(getPasswordSettingUsecase);
  return ChangePasswordWhileLoginViewmodel(getPasswordSettingUsecaseProvider,changePasswordUsecaseProvider);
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
  return Changepasswordwhileloginusecase(ref.read(changePassworRepositoryProvider));
}
);