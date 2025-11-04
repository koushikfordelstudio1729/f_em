class DscKycForeignOrganisationStep1State {
  final String mobileNumber;
  final String organisationName;
  final bool showForm;

  final String fullName;
  final String email;
  final String organisationUnit;
  final String pan;
  final String dateOfBirth;
  final String gender;
  final String addressLine1;
  final String addressLine2;
  final String country;
  final String zipCode;
  final String state;
  final String district;

  DscKycForeignOrganisationStep1State({
    required this.mobileNumber,
    required this.organisationName,
    required this.showForm,
    required this.fullName,
    required this.email,
    required this.organisationUnit,
    required this.pan,
    required this.dateOfBirth,
    required this.gender,
    required this.addressLine1,
    required this.addressLine2,
    required this.country,
    required this.zipCode,
    required this.state,
    required this.district,
  });

  DscKycForeignOrganisationStep1State.initial()
      : mobileNumber = '',
        organisationName = '',
        showForm = false,
        fullName = '',
        email = '',
        organisationUnit = '',
        pan = '',
        dateOfBirth = '',
        gender = 'Male',
        addressLine1 = '',
        addressLine2 = '',
        country = 'India',
        zipCode = '',
        state = 'West Bengal',
        district = 'Darjeeling';

  DscKycForeignOrganisationStep1State copyWith({
    String? mobileNumber,
    String? organisationName,
    bool? showForm,
    String? fullName,
    String? email,
    String? organisationUnit,
    String? pan,
    String? dateOfBirth,
    String? gender,
    String? addressLine1,
    String? addressLine2,
    String? country,
    String? zipCode,
    String? state,
    String? district,
  }) {
    return DscKycForeignOrganisationStep1State(
      mobileNumber: mobileNumber ?? this.mobileNumber,
      organisationName: organisationName ?? this.organisationName,
      showForm: showForm ?? this.showForm,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      organisationUnit: organisationUnit ?? this.organisationUnit,
      pan: pan ?? this.pan,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      country: country ?? this.country,
      zipCode: zipCode ?? this.zipCode,
      state: state ?? this.state,
      district: district ?? this.district,
    );
  }
}
