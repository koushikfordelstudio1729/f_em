class PanVerificationState {
  final String panNumber;
  final String dob;
  final String selectedName;
  final bool isSubmitting;

  const PanVerificationState({
    this.panNumber = '',
    this.dob = '',
    this.selectedName = 'Aadhaar',
    this.isSubmitting = false,
  });

  PanVerificationState copyWith({
    String? panNumber,
    String? dob,
    String? selectedName, 
    bool? isSubmitting,
  }) {
    return PanVerificationState(
      panNumber: panNumber ?? this.panNumber,
      dob: dob ?? this.dob,
      selectedName: selectedName ?? this.selectedName,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}
