import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';

class PartnerPersonalInfoEntity {
  final String mobileNumber;
  final String email;
  final String dateOfBirth;
  final String name;
  final String pan;
  final String gender;
  final String alternateNumber;

  PartnerPersonalInfoEntity({
    required this.mobileNumber,
    required this.email,
    required this.dateOfBirth,
    required this.name,
    required this.pan,
    required this.gender,
    required this.alternateNumber,
  });

  List<List<InfoItem>> toSectionedData() {
    return [
      [
        InfoItem(label: 'Mobile number', value: mobileNumber),
        InfoItem(label: 'Email ID', value: email),
        InfoItem(label: 'Date of Birth', value: dateOfBirth),
      ],
      [
        InfoItem(label: 'Name', value: name),
        InfoItem(label: 'PAN', value: pan),
        InfoItem(label: 'Gender', value: gender),
        InfoItem(label: 'Alternative number', value: alternateNumber),
      ]
    ];
  }
}
