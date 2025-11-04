import '../entities/subscriber_agreement_entity.dart';
import '../repositories/subscriber_agreement_repository.dart';

class GetSubscriberAgreementUseCase {
  final SubscriberAgreementRepository repository;

  GetSubscriberAgreementUseCase({required this.repository});

  Future<List<SubscriberAgreementEntity>> call() {
    return repository.getSubscriberAgreement();
  }
}
