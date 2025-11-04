class AddressEntity {
  final String addressLine1;
  final String addressLine2;
  final String country;
  final String zipCode;
  final String state;
  final String district;

  const AddressEntity({
    this.addressLine1 = '',
    this.addressLine2 = '',
    this.country = '',
    this.zipCode = '',
    this.state = '',
    this.district = '',
  });

  AddressEntity copyWith({
    String? addressLine1,
    String? addressLine2,
    String? country,
    String? zipCode,
    String? state,
    String? district,
  }) {
    return AddressEntity(
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      country: country ?? this.country,
      zipCode: zipCode ?? this.zipCode,
      state: state ?? this.state,
      district: district ?? this.district,
    );
  }

  bool get isComplete {
    return addressLine1.isNotEmpty &&
        addressLine2.isNotEmpty &&
        country.isNotEmpty &&
        zipCode.isNotEmpty &&
        state.isNotEmpty &&
        district.isNotEmpty;
  }

  @override
  String toString() {
    return '''
AddressEntity(
  addressLine1: $addressLine1,
  addressLine2: $addressLine2,
  country: $country,
  zipCode: $zipCode,
  state: $state,
  district: $district,
)
''';
  }
}
