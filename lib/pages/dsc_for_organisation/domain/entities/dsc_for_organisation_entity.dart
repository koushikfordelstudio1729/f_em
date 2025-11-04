class OrganizationEntity {
  final String classType;
  final String userType;
  final String? gstin;
  final bool isGstExempted;
  final String organizationType;
  final String organizationName;
  final String pan;
  final String postalCode;
  final String addressLine1;
  final String addressLine2;
  final String state;
  final String city;
  final String country;
  final DateTime incorporationDate;
  final bool isEnrolledWithEMudhra;

  OrganizationEntity({
    required this.classType,
    required this.userType,
    this.gstin,
    required this.isGstExempted,
    required this.organizationType,
    required this.organizationName,
    required this.pan,
    required this.postalCode,
    required this.addressLine1,
    required this.addressLine2,
    required this.state,
    required this.city,
    required this.country,
    required this.incorporationDate,
    required this.isEnrolledWithEMudhra,
  });

  OrganizationEntity copyWith({
    String? classType,
    String? userType,
    String? gstin,
    bool? isGstExempted,
    String? organizationType,
    String? organizationName,
    String? pan,
    String? postalCode,
    String? addressLine1,
    String? addressLine2,
    String? state,
    String? city,
    String? country,
    DateTime? incorporationDate,
    bool? isEnrolledWithEMudhra,
  }) {
    return OrganizationEntity(
      classType: classType ?? this.classType,
      userType: userType ?? this.userType,
      gstin: gstin ?? this.gstin,
      isGstExempted: isGstExempted ?? this.isGstExempted,
      organizationType: organizationType ?? this.organizationType,
      organizationName: organizationName ?? this.organizationName,
      pan: pan ?? this.pan,
      postalCode: postalCode ?? this.postalCode,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      state: state ?? this.state,
      city: city ?? this.city,
      country: country ?? this.country,
      incorporationDate: incorporationDate ?? this.incorporationDate,
      isEnrolledWithEMudhra:
          isEnrolledWithEMudhra ?? this.isEnrolledWithEMudhra,
    );
  }
}
