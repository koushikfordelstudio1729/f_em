import '../../domain/entities/biometric_credential_entity.dart';
import '../../domain/repositories/biometric_repository.dart';
import '../datasource/biometric_local_datasource.dart';
import '../models/biometric_credential_model.dart';

class BiometricRepositoryImpl implements BiometricRepository {
  final BiometricLocalDataSource dataSource;

  BiometricRepositoryImpl(this.dataSource);

  @override
  Future<bool> isBiometricAvailable() async {
    return await dataSource.isBiometricAvailable();
  }

  @override
  Future<bool> isBiometricEnabled() async {
    return await dataSource.isBiometricEnabled();
  }

  @override
  Future<bool> storeBiometricCredential(
      BiometricCredentialEntity credential) async {
    final model = BiometricCredentialModel.fromEntity(credential);
    return await dataSource.storeCredential(model);
  }

  @override
  Future<BiometricCredentialEntity?> retrieveBiometricCredential() async {
    print('Retrieving biometric credential... in repo impl');
    final model = await dataSource.retrieveCredential();
    return model?.toEntity();
  }

  @override
  Future<bool> deleteBiometricCredential() async {
    return await dataSource.deleteCredential();
  }
}
