import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/constants/app_constants.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import '../environment/global_environment.dart';

class ApiConfig {
  static final String baseUrl = GlobalEnvironment.apiBaseUrl;
  static const int timeoutSeconds = AppConstants.networkTimeout;
  final CentralizedLocalStorageService _centralizedLocalStorageService;

  ApiConfig(this._centralizedLocalStorageService);

  static Map<String, String> defaultHeaders = {
    'Content-Type': ApiEndpoints.contentType,
    'Accept': ApiEndpoints.accept,
  };

  /// Combines the base URL with a specific endpoint.
  Future<String> getApiUrl(String endpoint) async {
    final matchedEndpoint = ApiEndpoints.endpoints.firstWhere(
      (ep) => ep.path == endpoint,
      orElse: () =>
          throw Exception('Endpoint $endpoint not found in ApiEndpoints'),
    );

    final selectedRegion =
        await _centralizedLocalStorageService.getData("selectedRegion");

    print("get selectedRegion: $selectedRegion");

    // If the selected region exists, use it as the base URL, otherwise, use the default base URL
    final baseApiUrl =
        selectedRegion.toString().isNotEmpty && selectedRegion != null
            ? '$selectedRegion/api'
            : baseUrl;
    print("$baseApiUrl${matchedEndpoint.path}");
    return "$baseApiUrl${matchedEndpoint.path}";
  }

  static bool isAuthRequired(String path) {
    // Iterate through the list of endpoints
    for (final endpoint in ApiEndpoints.endpoints) {
      if (endpoint.path == path) {
        // Return whether the endpoint requires authentication
        return endpoint.requiresAuth;
      }
    }

    // If no matching endpoint is found
    return false; // Default to false if the endpoint is not found
  }
}
