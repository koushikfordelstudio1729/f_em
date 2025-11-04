import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/profile_page/data/model/country_model.dart';
import 'package:em_signer_flutter/pages/profile_page/data/model/department_model.dart';

class ProfileDetialsDatasource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  ProfileDetialsDatasource(this._dioClient, this._errorHandler);

  Future<String> updateProfileDetails( Map<String, dynamic>? updatedProfileDetails)
  async {
    
   try {
      final url = ApiEndpoints.updateProfileDetails.path;
      final response = await _dioClient.dio.post(url,
      data: updatedProfileDetails
      );
      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
            
           return 'Success';
      } else {
        return 'Failure';
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      return '';
    }
  }
Future<List<CountryModel>> fetchCountryList()async {
    
   try {
      final url = ApiEndpoints.courntryListApi.path;
      final response = await _dioClient.dio.get(url);
      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
            
           return (response.data['Response'] as List)
            .map((e) => CountryModel.fromJson(e))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      return [];
    }
  }
  Future<List<DepartmentModel>> fetchDepartmentList()async {
    
   try {
      final url = ApiEndpoints.departmentListApi.path;
      final response = await _dioClient.dio.get(url);
      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
            
           return (response.data['Response'] as List)
            .map((e) => DepartmentModel.fromJson(e))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      return [];
    }
  }
  
}