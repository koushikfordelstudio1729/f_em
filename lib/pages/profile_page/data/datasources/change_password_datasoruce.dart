import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/profile_page/data/model/change_password_respone_model.dart';
import 'package:em_signer_flutter/pages/profile_page/data/model/password_settings_model.dart';

class ChangePasswordDatasoruce {
 final DioClient _dioClient;
 final ErrorHandler _errorHandler; 

 ChangePasswordDatasoruce(this._dioClient,this._errorHandler);
 
 Future<PasswordSettingsModel> getPasswordSettings(String email) async
 {
    final url = ApiEndpoints.getPasswordSettingUrl.path;
    final respone = await _dioClient.dio.get(url,queryParameters: {'userid':email});

    if(respone.statusCode ==200 &&respone.data['Response']!=null&&respone.data['Response']!=null)
    {
        return PasswordSettingsModel.fromJson(Map<String,dynamic>.from(respone.data['Response']));
    }
    else{
      throw Exception('Failed to change the password.');
    }

 }
 
  
  Future<ChangePasswordResponeModel> changePassword(
      String email, String currentPassword, String newPassword) async {
    final url = ApiEndpoints.changePassword.path;

    try {
      final response = await _dioClient.dio.post(url, data: {
        'EmailId': email,
        'CurrentPassword': currentPassword,
        'NewPassword': newPassword,
      });

      if (response.statusCode == 200 && response.data['Response'] != null) {
        
        //return response.data['Response'];
        return ChangePasswordResponeModel.fromJson(response.data);
      } else {
        throw Exception('Failed to change password. Please try again.');
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error during password change.');
    }
  }

  
}