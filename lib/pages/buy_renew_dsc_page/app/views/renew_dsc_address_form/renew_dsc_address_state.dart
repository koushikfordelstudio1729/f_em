class RenewDscAddressState {
  final String email;
  final bool isSameAsBilling;
  final String addressLine1;
  final String addressLine2;
  final String country;
  final String zipCode;
  final String state;
  final String district;
  final String name;
  final bool isLoading;

  const RenewDscAddressState({
    this.email = '',
    this.name = 'Rajiv',
    this.isSameAsBilling = false,
    this.addressLine1 = '',
    this.addressLine2 = '',
    this.country = 'India',
    this.zipCode = '',
    this.state = '',
    this.district = '',
    this.isLoading = false,
  });

  RenewDscAddressState copyWith({
    String? email,
    bool? isSameAsBilling,
    String? addressLine1,
    String? addressLine2,
    String? country,
    String? zipCode,
    String? state,
    String? district,
    String? name,
    bool? isLoading,
  }) {
    return RenewDscAddressState(
      email: email ?? this.email,
      isSameAsBilling: isSameAsBilling ?? this.isSameAsBilling,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      country: country ?? this.country,
      zipCode: zipCode ?? this.zipCode,
      state: state ?? this.state,
      district: district ?? this.district,
      name: name ?? this.name,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
