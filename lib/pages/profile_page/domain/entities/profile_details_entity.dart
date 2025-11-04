class ProfileDetailsEntity {
  final String? subscriberId;
  final String? address;
  final String? signatureType;
  final String? adhocSignatureType;
  final String? city;
  final String? contactNumber;
  final String? department;
  final String? designation;
  final String? emailId;
  final String? endDate;
  final String? fullName;
  final String? state;
  final String? organization;
  final String? zipCode;
  final String? planName;
  final String? subscribedOn;
  final String? expiresOn;
  final String? noofUsers;
  String profileImage = '';
  final String? country;
  final bool? isCreateEnvelope;
  final bool? isAdmin;
  final int? parentId;
  final bool? isEnvelope;
  final int? walletAmmount;
  final int? walletBalance;

  ProfileDetailsEntity(
      {required this.profileImage,
      this.subscriberId,
      required this.address,
      required this.signatureType,
      required this.adhocSignatureType,
      required this.city,
      required this.contactNumber,
      required this.department,
      required this.designation,
      required this.emailId,
      required this.endDate,
      required this.fullName,
      required this.state,
      required this.organization,
      required this.zipCode,
      required this.planName,
      required this.subscribedOn,
      required this.expiresOn,
      required this.noofUsers,
      required this.isCreateEnvelope,
      required this.isAdmin,
      required this.parentId,
      required this.country,
      required this.isEnvelope,
      required this.walletAmmount,
      required this.walletBalance});

  Map<String, dynamic> toJson() {
    return {
      'ProfileImageData': profileImage ?? '',
      'ProfileImageName': 'Image.png',
      'Address': address ?? '',
      'MobileNumber': contactNumber ?? '',
      'Department': department ?? '',
      'City': city ?? '',
      'Designation': designation ?? '',
      'Name': fullName ?? '',
      'State': state ?? '',
      'ZipCode': zipCode ?? '',
      'Email': emailId ?? '',
      'CompanyName': organization ?? '',
      'Country': country ?? '',
      'CountryCode': '',
      'DepartmentID': 0,
      'IsAdmin': isAdmin ?? false,
      'ParentId': parentId ?? 0,
      'IsCreateEnvelope': isCreateEnvelope ?? false,
      'IsEnvelope': isEnvelope ?? false,
      'WalletAmmount': walletAmmount ?? 0,
      'WalletBalance': walletBalance ?? 0,
    };
  }

  // Deserialization method
  factory ProfileDetailsEntity.fromJson(Map<String, dynamic> json) {
    return ProfileDetailsEntity(
        subscriberId: json['subscriberId'],
        address: json['address'],
        signatureType: json['signatureType'],
        adhocSignatureType: json['adhocSignatureType'],
        city: json['city'],
        contactNumber: json['contactNumber'],
        department: json['department'],
        designation: json['designation'],
        emailId: json['emailId'],
        endDate: json['endDate'],
        fullName: json['fullName'],
        state: json['state'],
        organization: json['organization'],
        zipCode: json['zipCode'],
        subscribedOn: json['subscribedOn'],
        planName: json['planName'],
        expiresOn: json['expiresOn'],
        noofUsers: json['noofUsers'],
        profileImage: json['profileImage'],
        isAdmin: json['IsAdmin'],
        isCreateEnvelope: json['IsCreateEnvelope'],
        parentId: json['ParentId'],
        country: json['country'],
        isEnvelope: json['IsEnvelope'],
        walletAmmount: json['WalletAmmount'],
        walletBalance: json['WalletBalance']);
  }

  @override
  String toString() {
    return 'ProfileDetailsEntity(subscriberId: $subscriberId, address: $address, signatureType: $signatureType, adhocSignatureType: $adhocSignatureType, city: $city, contactNumber: $contactNumber, department: $department, designation: $designation, emailId: $emailId, endDate: $endDate, fullName: $fullName, state: $state, organization: $organization, zipCode: $zipCode, subscribedOn: $subscribedOn, planName: $planName, expiresOn: $expiresOn, noofUsers: $noofUsers, profileImage: $profileImage, country: $country, isEnvelope: $isEnvelope, walletAmmount: $walletAmmount, walletBalance: $walletBalance)';
  }
}
