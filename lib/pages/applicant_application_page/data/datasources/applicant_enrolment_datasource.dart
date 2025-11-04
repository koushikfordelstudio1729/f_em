import '../models/applicant_enrolment_model.dart';

/// Mock data source. Replace with actual API call using Dio.

class ApplicantEnrolmentDatasource {
  Future<List<ApplicantEnrolmentModel>> fetchSteps() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      ApplicantEnrolmentModel(
        step: 'Mobile verification',
        state: 'completed',
        time: DateTime.now().toIso8601String(),
      ),
      ApplicantEnrolmentModel(
        step: 'Email verification',
        state: 'pending',
        time: null,
      ),
    ];
  }
}
