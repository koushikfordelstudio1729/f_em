class ReferDscPartnerPortalState {
  final bool isLoading;

  // Partner details
  final String name;
  final String mobileNumber;
  final String email;

  // Certificate selections
  final String? certificateFor;
  final String? certificateType;
  final String? certificateValidity;
  final String? downloadTo;

  // Product price section
  final bool includeSupportServices;
  final String? selectedSupportOption;
  final int basePrice;
  final int supportPrice;

  ReferDscPartnerPortalState({
    this.isLoading = true,
    this.name = '',
    this.mobileNumber = '',
    this.email = '',
    this.certificateFor,
    this.certificateType,
    this.certificateValidity,
    this.downloadTo,
    this.includeSupportServices = false,
    this.selectedSupportOption,
    this.basePrice = 1500,
    this.supportPrice = 0,
  });

  int get totalPrice => basePrice + supportPrice;

  /// Assume commission is 40% of basePrice (custom logic can replace this)
  int get commissionAmount => (basePrice * 0.4).round();
  int get commissionPercentage => 40;

  String get formattedCommission => '₹$commissionAmount ($commissionPercentage%)';

  String get additionalPriceText =>
      includeSupportServices && supportPrice > 0 ? '₹$supportPrice' : '–';

  ReferDscPartnerPortalState copyWith({
    bool? isLoading,
    String? name,
    String? mobileNumber,
    String? email,
    String? certificateFor,
    String? certificateType,
    String? certificateValidity,
    String? downloadTo,
    bool? includeSupportServices,
    String? selectedSupportOption,
    int? basePrice,
    int? supportPrice,
  }) {
    return ReferDscPartnerPortalState(
      isLoading: isLoading ?? this.isLoading,
      name: name ?? this.name,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      email: email ?? this.email,
      certificateFor: certificateFor ?? this.certificateFor,
      certificateType: certificateType ?? this.certificateType,
      certificateValidity: certificateValidity ?? this.certificateValidity,
      downloadTo: downloadTo ?? this.downloadTo,
      includeSupportServices: includeSupportServices ?? this.includeSupportServices,
      selectedSupportOption: selectedSupportOption ?? this.selectedSupportOption,
      basePrice: basePrice ?? this.basePrice,
      supportPrice: supportPrice ?? this.supportPrice,
    );
  }
}
