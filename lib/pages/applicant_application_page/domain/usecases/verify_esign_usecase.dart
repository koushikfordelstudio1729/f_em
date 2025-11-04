import '../../../../commons/domain/entities/kyc_application_entity.dart';
import '../repositories/kyc_application_repository.dart';

class GetVerifyESignUseCase {
  final KycApplicationRepository repository;

  GetVerifyESignUseCase(this.repository);

  Future<KycApplicationEntity> call() {
    return repository.verifyESign();
  }
}
