class BuyDscRequestState {
  final String selectedCertType;
  final String selectedValidity;
  final bool isOutsideIndia;

  const BuyDscRequestState({
    this.selectedCertType = 'Signature',
    this.selectedValidity = '1 Year',
    this.isOutsideIndia = false,
  });

  BuyDscRequestState copyWith({
    String? selectedCertType,
    String? selectedValidity,
    bool? isOutsideIndia,
  }) {
    return BuyDscRequestState(
      selectedCertType: selectedCertType ?? this.selectedCertType,
      selectedValidity: selectedValidity ?? this.selectedValidity,
      isOutsideIndia: isOutsideIndia ?? this.isOutsideIndia,
    );
  }
}
