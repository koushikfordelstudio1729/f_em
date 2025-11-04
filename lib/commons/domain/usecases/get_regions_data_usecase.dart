import 'package:em_signer_flutter/commons/domain/entities/data_region_entity.dart';
import 'package:em_signer_flutter/commons/domain/repositories/centralized_data_repository.dart';

class GetRegionsDataUsecase {
  final CentralizedDataRepository _repository;

  GetRegionsDataUsecase(this._repository);

  Future<List<DataRegionEntity>> call(String? email) async {
    return await _repository.getDataRegions(email);
  }
}
