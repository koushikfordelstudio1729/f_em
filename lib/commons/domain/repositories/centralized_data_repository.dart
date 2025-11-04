import 'package:em_signer_flutter/commons/domain/entities/data_region_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/hsm_certificate_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';

abstract class CentralizedDataRepository {
  // Future<TokenEntity> getTokenByEmailAndPassword(String email, String password);
  Future<void> logout();
  Future<bool> resetPassword(String email);
  Future<bool> changePassword(
      String email, String currentPassword, String newPassword);
  Future<UserEntity> getUserProfile();
  Future<List<DataRegionEntity>> getDataRegions(String? email);
  Future<List<HsmCertificateEntity>> getHsmCertificates();
  Future<bool> validteHsmCertificatePin(HsmCertificateEntity hsmCertificate, String pin);
  Future<bool> setHsmCertificatePin(HsmCertificateEntity hsmCertificate, String pin);
}
