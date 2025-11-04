import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

import '../../data/datasource/biometric_local_datasource.dart';
import '../../data/repositories/biometric_repository_impl.dart';
import '../../domain/repositories/biometric_repository.dart';
import '../../domain/usecases/check_biometric_available_usecase.dart';
import '../../domain/usecases/check_biometric_enabled_usecase.dart';
import '../../domain/usecases/delete_credential_usecase.dart';
import '../../domain/usecases/retrieve_credential_usecase.dart';
import '../../domain/usecases/store_credential_usecase.dart';
import '../viewmodel/biometric_state.dart';
import '../viewmodel/biometric_viewmodel.dart';

/// Local Authentication provider
final localAuthProvider = Provider<LocalAuthentication>((ref) {
  return LocalAuthentication();
});

/// DataSource provider (Hive-backed)
final biometricDataSourceProvider = Provider<BiometricLocalDataSource>((ref) {
  return BiometricLocalDataSourceImpl(
    localAuth: ref.read(localAuthProvider),
  );
});

/// Repository provider
final biometricRepositoryProvider = Provider<BiometricRepository>((ref) {
  return BiometricRepositoryImpl(
    ref.read(biometricDataSourceProvider),
  );
});

/// Use-case providers
final checkBiometricAvailableUseCaseProvider =
    Provider<CheckBiometricAvailableUseCase>((ref) {
  return CheckBiometricAvailableUseCase(
    ref.read(biometricRepositoryProvider),
  );
});

final checkBiometricEnabledUseCaseProvider =
    Provider<CheckBiometricEnabledUseCase>((ref) {
  return CheckBiometricEnabledUseCase(
    ref.read(biometricRepositoryProvider),
  );
});

final storeBiometricCredentialUseCaseProvider =
    Provider<StoreBiometricCredentialUseCase>((ref) {
  return StoreBiometricCredentialUseCase(
    ref.read(biometricRepositoryProvider),
  );
});

final retrieveBiometricCredentialUseCaseProvider =
    Provider<RetrieveBiometricCredentialUseCase>((ref) {
  return RetrieveBiometricCredentialUseCase(
    ref.read(biometricRepositoryProvider),
  );
});

final deleteBiometricCredentialUseCaseProvider =
    Provider<DeleteBiometricCredentialUseCase>((ref) {
  return DeleteBiometricCredentialUseCase(
    ref.read(biometricRepositoryProvider),
  );
});

/// Biometric ViewModel provider
final biometricProvider =
    StateNotifierProvider<BiometricViewModel, BiometricState>((ref) {
  return BiometricViewModel(
    ref.read(checkBiometricAvailableUseCaseProvider),
    ref.read(checkBiometricEnabledUseCaseProvider),
    ref.read(storeBiometricCredentialUseCaseProvider),
    ref.read(retrieveBiometricCredentialUseCaseProvider),
    ref.read(deleteBiometricCredentialUseCaseProvider),
    ref,
  );
});
