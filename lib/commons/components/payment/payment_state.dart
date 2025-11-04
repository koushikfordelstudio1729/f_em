class PaymentState {
  final bool isLoading;
  final String mobileNumber;
  final String email;
  final String organisationPan;
  final String addressLine1;
  final String addressLine2;
  final String postalCode;
  final String state;
  final String city;
  final String country;
  final bool isDscAddressSameAsBilling;
  final bool isFormValid; 
  PaymentState({
    required this.isLoading,
    required this.mobileNumber,
    required this.email,
    required this.organisationPan,
    required this.addressLine1,
    required this.addressLine2,
    required this.postalCode,
    required this.state,
    required this.city,
    required this.country,
    required this.isDscAddressSameAsBilling,
    required this.isFormValid, 
  });

  factory PaymentState.initial() {
    return PaymentState(
      isLoading: false,
      mobileNumber: '',
      email: '',
      organisationPan: '',
      addressLine1: '',
      addressLine2: '',
      postalCode: '',
      state: '',
      city: 'Mumbai',
      country: 'India',
      isDscAddressSameAsBilling: true,
      isFormValid: false, 
    );
  }

  PaymentState copyWith({
    bool? isLoading,
    String? mobileNumber,
    String? email,
    String? organisationPan,
    String? addressLine1,
    String? addressLine2,
    String? postalCode,
    String? state,
    String? city,
    String? country,
    bool? isDscAddressSameAsBilling,
    bool? isFormValid, 
  }) {
    return PaymentState(
      isLoading: isLoading ?? this.isLoading,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      email: email ?? this.email,
      organisationPan: organisationPan ?? this.organisationPan,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      postalCode: postalCode ?? this.postalCode,
      state: state ?? this.state,
      city: city ?? this.city,
      country: country ?? this.country,
      isDscAddressSameAsBilling:
          isDscAddressSameAsBilling ?? this.isDscAddressSameAsBilling,
      isFormValid:
          isFormValid ?? this.isFormValid, 
    );
  }
}
