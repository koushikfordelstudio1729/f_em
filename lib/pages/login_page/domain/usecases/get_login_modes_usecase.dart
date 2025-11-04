import 'package:em_signer_flutter/commons/domain/entities/login_modes_entity.dart';
import '../repositories/login_repository.dart';

class GetSelectedLoginModesUsecase{
  final LoginRepository _repository;

  GetSelectedLoginModesUsecase(this._repository);

  Future<LoginModesEntity> call(String? email, String? selectedRegion) async {
    return await _repository.getLoginModes(email, selectedRegion);
  }
}