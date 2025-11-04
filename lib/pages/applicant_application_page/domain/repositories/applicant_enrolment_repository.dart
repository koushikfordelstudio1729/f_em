import '../entities/applicant_enrolment_entity.dart';

/// Abstract repository to decouple domain from data source

abstract class ApplicantEnrolmentRepository {
  Future<List<ApplicantEnrolmentEntity>> getSteps();
}
