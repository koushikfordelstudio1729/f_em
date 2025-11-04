import '../../domain/entities/subscriber_agreement_entity.dart';

/// Represents the API response structure for the subscriber agreement.
class SubscriberAgreementModel {
  final List<String> base64Pages;

  SubscriberAgreementModel({required this.base64Pages});

  factory SubscriberAgreementModel.fromJson(Map<String, dynamic> json) {
    return SubscriberAgreementModel(
      base64Pages: List<String>.from(json['pages']),
    );
  }

  SubscriberAgreementEntity toEntity() {
    return SubscriberAgreementEntity(
      base64Pages: base64Pages,
      fileName: '', // Provide appropriate value or map from model
      header: '',   // Provide appropriate value or map from model
      description: '', // Provide appropriate value or map from model
    );
  }
}
