import 'package:em_signer_flutter/pages/applicant_application_page/domain/repositories/subscriber_agreement_repository.dart';

class SubmitSubscriberAgreementUsecase {
  final SubscriberAgreementRepository repository;

  SubmitSubscriberAgreementUsecase(this.repository);

  Future<bool> call() async {
    return await repository.submitSubscriberAgreement();
  }
}