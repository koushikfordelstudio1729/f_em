import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';

class PasswordVerificationDatasource {
  final DioClient dioClient;
  final ErrorHandler errorHandler;

  PasswordVerificationDatasource(this.dioClient, this.errorHandler);

  Future<bool> verifyPassword(String email, String password) async {
    final url = ApiEndpoints.login.path;
    try {
      final response = await dioClient.dio.post(url, data: {
        'UserName': email,
        'Password': password,
      });

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      rethrow;
    }
  }
}
