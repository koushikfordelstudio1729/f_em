class ApplicantEntity {
  final String name;
  final String email;
  final String gender;
  final String pan;
  final String dob;
  final String address;
  final String state;
  final String country;
  final String pin;
  final String mobile;

  const ApplicantEntity({
    required this.name,
    required this.email,
    required this.gender,
    required this.pan,
    required this.dob,
    required this.address,
    required this.state,
    required this.country,
    required this.pin,
    required this.mobile,
  });

  factory ApplicantEntity.empty() {
    return const ApplicantEntity(
      name: '',
      email: '',
      gender: '',
      pan: '',
      dob: '',
      address: '',
      state: '',
      country: '',
      pin: '',
      mobile: '',
    );
  }

  ApplicantEntity copyWith({
    String? name,
    String? email,
    String? gender,
    String? pan,
    String? dob,
    String? address,
    String? state,
    String? country,
    String? pin,
    String? mobile,
  }) {
    return ApplicantEntity(
      name: name ?? this.name,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      pan: pan ?? this.pan,
      dob: dob ?? this.dob,
      address: address ?? this.address,
      state: state ?? this.state,
      country: country ?? this.country,
      pin: pin ?? this.pin,
      mobile: mobile ?? this.mobile,
    );
  }
}
