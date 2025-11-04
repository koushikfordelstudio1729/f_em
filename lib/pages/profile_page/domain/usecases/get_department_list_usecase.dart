import 'package:em_signer_flutter/pages/profile_page/domain/entities/departments_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/repositories/profile_details_repositories.dart';

class GetDepartmentListUsecase {
  final ProfileDetailsRepository _profileDetailsRepository;
  
  GetDepartmentListUsecase(this._profileDetailsRepository);

  Future<List<DepartmentsEntity>> call() async {
    final result = await _profileDetailsRepository.getDepartmentList();
    return result;
  }

}