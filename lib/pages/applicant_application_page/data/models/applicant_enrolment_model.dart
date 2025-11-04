import '../../domain/entities/applicant_enrolment_entity.dart';

/// Model class to map API response data to internal entity

class ApplicantEnrolmentModel {
  final String step;
  final String state;
  final String? time;

  ApplicantEnrolmentModel({
    required this.step,
    required this.state,
    this.time,
  });

  factory ApplicantEnrolmentModel.fromJson(Map<String, dynamic> json) {
    return ApplicantEnrolmentModel(
      step: json['step'],
      state: json['state'],
      time: json['time'],
    );
  }

  ApplicantEnrolmentEntity toEntity() {
    return ApplicantEnrolmentEntity(
      stepTitle: step,
      status: state,
      completedOn: time != null ? DateTime.tryParse(time!) : null,
    );
  }
}
