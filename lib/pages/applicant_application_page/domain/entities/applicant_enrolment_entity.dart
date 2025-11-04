/// Represents the applicant enrolment data used in the UI.

class ApplicantEnrolmentEntity {
  final String stepTitle;
  final String status; // e.g., completed, pending
  final DateTime? completedOn;

  ApplicantEnrolmentEntity({
    required this.stepTitle,
    required this.status,
    this.completedOn,
  });
}
