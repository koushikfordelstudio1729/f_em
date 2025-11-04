import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/e_sign_params_dto.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/data/models/all_envelope_model.dart';
import 'package:em_signer_flutter/commons/data/models/common_response.dart';
import 'package:em_signer_flutter/commons/data/models/envelope_model.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/signing_control_model.dart';
import 'package:em_signer_flutter/pages/home_page/data/models/youtube_video_list_model.dart';

class HomePageRemoteDatasource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler; // Inject ErrorHandler

  HomePageRemoteDatasource(this._dioClient, this._errorHandler);

  Future<List<AllEnvelopeModel>> getAllEnvelopes(
      int? pageSize,
      int? pageNumber,
      String selectedYear,
      String? catergoryName,
      String? startDate,
      String? docOwner,
      String? endDate,
      String? expiryStartDate,
      String? expiryEndDate) async {
    try {
      final url = ApiEndpoints.getAllDocumentsUrl.path;

      final Map<String, dynamic> data = {
        'PageSize': pageSize,
        'pageNumber': pageNumber,
        'SelectedYear': int.parse(selectedYear),
      };

      bool isSearch = false;

      if (docOwner != null) data['DocOwner'] = docOwner;
      data['StartDate'] =
          startDate != null && startDate != 'Select date' ? startDate : "";
      data['EndDate'] =
          endDate != null && endDate != 'Select date' ? endDate : "";
      data['ExpiryFromDate'] =
          expiryStartDate != null && expiryStartDate != 'Select date'
              ? expiryStartDate
              : "";
      data['ExpiryToDate'] =
          expiryEndDate != null && expiryEndDate != 'Select date'
              ? expiryEndDate
              : "";
      // if (startDate != null) data['StartDate'] = startDate;
      // if (endDate!=null) data['EndDate'] = endDate;
      // if (expiryStartDate!=null) data['ExpiryFromDate'] = expiryStartDate;
      // if (expiryEndDate!=null) data['ExpiryToDate'] = expiryEndDate;
      if (catergoryName != null) data['TemplateName'] = catergoryName;

      if (docOwner != '' ||
          startDate != '' ||
          endDate != '' ||
          expiryStartDate != '' ||
          expiryEndDate != '' ||
          catergoryName != '') {
        isSearch = true;
      }
      data['IsSearch'] = isSearch;

      final response = await _dioClient.dio.post(url, data: data);

      // final response = await _dioClient.dio.post(url, data: {
      //   'SelectedYear': int.parse(selectedYear),
      //   'pagenumber': pageNumber,
      //   'pageSize': pageSize
      // });

      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return (response.data['Response'] as List)
            .map((e) => AllEnvelopeModel.fromJson(e))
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

  Future<List<EnvelopeModel>> getEnvelopes(
    String status,
    int? pageSize,
    int currentPage,
    String selectedYear, {
    String? docOwner,
    String? startDate,
    String? declinedDate,
    String? recalledDate,
    String? declinedBy,
    String? purgedDate,
    String? voidedDate,
    String? inactiveDate,
    String? categoryName,
    String? lastSignedBy,
    String? endDate,
    String? completedStartDate,
    String? completedEndDate,
    String? expiryStartDate,
    String? expiryEndDate,
    String? declinedEndDate,
    String? recalledEndDate,
    String? inactiveEndDate,
  }) async {
    try {
      final url = ApiEndpoints.getDocumentsByStatusUrl.path;
      if (selectedYear == '') {
        selectedYear = DateTime.now().year.toString();
      }
      // Prepare the data map dynamically
      final Map<String, dynamic> data = {
        // 'PageSize': pageSize,
        'pageNumber': currentPage,
        'Status': status,
        'SelectedYear': selectedYear,
      };
      bool isSearch = false;

      // Add only non-null parameters to the request
      if (docOwner != null) {
        data['DocOwner'] = docOwner;
        data['StartDate'] =
            startDate != null && startDate != 'Select date' ? startDate : "";
        data['EndDate'] =
            endDate != null && endDate != 'Select date' ? endDate : "";
        data['CompletedDate'] =
            completedStartDate != null && completedStartDate != 'Select date'
                ? completedStartDate
                : "";
        data['CompletedEndDate'] =
            completedEndDate != null && completedEndDate != 'Select date'
                ? completedEndDate
                : "";
        if (categoryName != null) data['TemplateName'] = categoryName;
        data['ExpiryFromDate'] =
            expiryStartDate != null && expiryStartDate != 'Select date'
                ? expiryStartDate
                : "";
        data['ExpiryEndDate'] =
            expiryEndDate != null && expiryEndDate != 'Select date'
                ? expiryEndDate
                : "";
        data['DeclinedDate'] =
            declinedDate != null && declinedDate != 'Select date'
                ? declinedDate
                : "";
        data['DeclineEnddDate'] =
            declinedEndDate != null && declinedEndDate != 'Select date'
                ? declinedEndDate
                : "";
        data['RecalledEndDate'] =
            recalledEndDate != null && recalledEndDate != 'Select date'
                ? recalledEndDate
                : "";
        data['RecalledDate'] =
            recalledDate != null && recalledDate != 'Select date'
                ? recalledDate
                : "";
        data['InactiveDate'] =
            inactiveDate != null && inactiveDate != 'Select date'
                ? inactiveDate
                : "";
        data['InactiveEndDate'] =
            inactiveEndDate != null && inactiveEndDate != 'Select date'
                ? inactiveEndDate
                : "";

        if (declinedBy != null) data['DeclinedBy'] = declinedBy;

        //if (recalledBy!=null) data['RecalledBy'] = recalledBy;

        if (lastSignedBy != null) data['LastSignedBy'] = lastSignedBy;

        if (docOwner != '' ||
            startDate!.isNotEmpty ||
            endDate!.isNotEmpty ||
            (completedStartDate != null && completedStartDate.isNotEmpty) ||
            (completedEndDate != null && completedEndDate != '') ||
            categoryName != '' ||
            expiryStartDate != '' ||
            expiryEndDate != '' ||
            (declinedDate != null && declinedDate.isNotEmpty) ||
            (declinedEndDate != null && declinedEndDate.isNotEmpty) ||
            (recalledEndDate != null && recalledEndDate.isNotEmpty) ||
            (recalledDate != null && recalledDate.isNotEmpty) ||
            (inactiveDate != null && inactiveDate.isNotEmpty) ||
            (inactiveEndDate != null && inactiveDate!.isNotEmpty) ||
            (declinedEndDate != null && declinedEndDate.isNotEmpty) ||
            (declinedBy != null && declinedBy.isNotEmpty) ||
            lastSignedBy != '') {
          isSearch = true;
        }
      }
      data['IsSearch'] = isSearch;

      final response = await _dioClient.dio.post(url, data: data);

      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'].isNotEmpty) {
        return (response.data['Response'] as List)
            .map((e) => EnvelopeModel.fromJson(e))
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

  Future<void> getNotifications() async {
    // TODO: Implement the getNotifications method
  }

  Future<List<SigningControlModel>> getDraftsDataByDocumentId(
      int documentId) async {
    try {
      final url = ApiEndpoints.getDraftsData.path;

      final response = await _dioClient.dio.post(
        url,
        data: {"DocumentID": documentId},
      );

      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return (response.data['Response'] as List)
            .map((e) => SigningControlModel.fromJson(e, 0))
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

  Future<CommonResponse> bulkeSignDoc(
      List<Map<String, dynamic>> workflowDetails, ESignParamsDto dto) async {
    try {
      final url = ApiEndpoints.bulkSign.path;

      final jsonData = {
        "WorkflowDetails": workflowDetails,
        "eSignParams": dto,
        "EsignVersion": 3
      };
      final jsonString = jsonEncode(jsonData);

      print('Bulk eSign data $jsonString');

      final response = await _dioClient.dio.post(url, data: jsonData);

      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return CommonResponse.fromJson(response.data);
      } else {
        return CommonResponse.fromJson(response.data);
      }
    } on DioException catch (e) {
      final errorMessage = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.generic,
      );
    }
  }

  Future<CommonResponse> bulkSignDoc(
      String signatureImage, List<Map<String, dynamic>> workFlowDetails) async {
    try {
      final url = ApiEndpoints.bulkSign.path;

      final response = await _dioClient.dio.post(
        url,
        data: {
          "SignatureImage": signatureImage,
          "WorkflowDetails": workFlowDetails
        },
      );

      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return CommonResponse.fromJson(response.data);
      } else {
        return CommonResponse.fromJson(response.data);
      }
    } on DioException catch (e) {
      final errorMessage = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.network,
      );
    } catch (e) {
      final errorMessage = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.generic,
      );
    }
  }

  Future<String> getImage(int documentId) async {
    try {
      final url = ApiEndpoints.getImage.path;

      final response = await _dioClient.dio.get(
        url,
        queryParameters: {
          'documentId': documentId,
        },
        options: Options(
          headers: {
            'Accept': 'application/octet-stream', // Request raw image data
            'Content-Type': 'application/json',
          },
          responseType: ResponseType.bytes, // Tell Dio to expect binary data
        ),
      );

      // Convert binary data to base64
      if (response.data != null) {
        final bytes = response.data as List<int>;
        final base64String = base64Encode(bytes);
        return base64String;
      }

      return '';
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      return '';
    }
  }

  Future<List<YoutubeVideoListModel>> getYouTubeVideoLinks() async {
    try {
      final url = ApiEndpoints.mobGetYouTubeVideoLinks.path;

      final response = await _dioClient.dio.post(
        url,
      );

      if (response != null) {
        List<dynamic> jsonList = response.data as List;

        List<YoutubeVideoListModel> videoList = jsonList
            .map((item) => YoutubeVideoListModel.fromJson(item))
            .toList();

        return videoList;
      } else {
        return [];
      }
    } on DioException catch (e) {
      final errorMessage = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.network,
      );
    } catch (e) {
      final errorMessage = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.generic,
      );
    }
  }
}
