class AadhaarNumberFormState {
  final String aadhaarNumber;
  final bool isButtonEnabled;
  final bool isRequesting;

  const AadhaarNumberFormState({
    this.aadhaarNumber = '',
    this.isButtonEnabled = false,
    this.isRequesting = false,
  });

  AadhaarNumberFormState copyWith({
    String? aadhaarNumber,
    bool? isButtonEnabled,
    bool? isRequesting,
  }) {
    return AadhaarNumberFormState(
      aadhaarNumber: aadhaarNumber ?? this.aadhaarNumber,
      isButtonEnabled: isButtonEnabled ?? this.isButtonEnabled,
      isRequesting: isRequesting ?? this.isRequesting,
    );
  }
}
