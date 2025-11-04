import '../entities/applicant_enrolment_entity.dart';
import '../repositories/applicant_enrolment_repository.dart';

/// Usecase to retrieve applicant enrolment KYC steps

class SubmitApplicantEnrolmentUsecase {
  final ApplicantEnrolmentRepository repository;

  SubmitApplicantEnrolmentUsecase(this.repository);

  Future<List<ApplicantEnrolmentEntity>> call() async {
    return await repository.getSteps();
  }
}
