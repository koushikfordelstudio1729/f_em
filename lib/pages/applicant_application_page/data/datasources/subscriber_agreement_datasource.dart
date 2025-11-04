import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import '../models/subscriber_agreement_model.dart';

abstract class SubscriberAgreementDataSource {
  /// Calls the API and returns the model
  Future<List<SubscriberAgreementModel>> fetchSubscriberAgreement();

  /// Submits the subscriber agreement
  Future<void> submitSubscriberAgreement(SubscriberAgreementModel agreement);
}

class SubscriberAgreementRemoteDataSource
    implements SubscriberAgreementDataSource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  SubscriberAgreementRemoteDataSource(this._dioClient, this._errorHandler);

  @override
  Future<List<SubscriberAgreementModel>> fetchSubscriberAgreement() async {
    // try {
    //   final response = await _dioClient.get(
    //     // ApiEndpoints.subscriberAgreement,
    //     ""
    //   );

    //   if (response.statusCode == 200) {
    //     return SubscriberAgreementModel.fromJson(response.data);
    //   } else {
    //     throw _errorHandler.handleError();
    //   }
    // } on DioException catch (e) {
    //   throw _errorHandler.handleDioError(e);
    // } catch (e) {
    //   throw _errorHandler.handleUnknownError(e);
    // }

    return [SubscriberAgreementModel(base64Pages: [""])];
  }

  @override
  Future<void> submitSubscriberAgreement(
      SubscriberAgreementModel agreement) async {
    //   try {
    //     final response = await _dioClient.post(
    //       ApiEndpoints.submitSubscriberAgreement,
    //       data: agreement.toJson(),
    //     );

    //     if (response.statusCode != 200 && response.statusCode != 201) {
    //       throw _errorHandler.handleHttpError(response.statusCode!);
    //     }
    //   } on DioException catch (e) {
    //     throw _errorHandler.handleDioError(e);
    //   } catch (e) {
    //     throw _errorHandler.handleUnknownError(e);
    //   }
    // }
  }
}
