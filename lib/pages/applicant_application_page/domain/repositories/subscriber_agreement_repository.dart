import '../entities/subscriber_agreement_entity.dart';

abstract class SubscriberAgreementRepository {
  /// Fetches subscriber agreement in base64 page list
  Future<List<SubscriberAgreementEntity>> getSubscriberAgreement();
  Future<bool> submitSubscriberAgreement();
}
