import '../../../../commons/domain/entities/kyc_application_entity.dart';

abstract class KycApplicationRepository {
  Future<KycApplicationEntity> verifyESign();
}
