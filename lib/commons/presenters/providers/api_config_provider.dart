import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/api_config.dart';

final centralizedLocalStorageProvider =
    Provider<CentralizedLocalStorageService>(
  (ref) => CentralizedLocalStorageService(),
);

final apiConfigProvider = Provider<ApiConfig>((ref) {
  final localStorageService = ref.read(centralizedLocalStorageProvider);

  return ApiConfig(
      localStorageService); // You can still use static members in ApiConfig
});
