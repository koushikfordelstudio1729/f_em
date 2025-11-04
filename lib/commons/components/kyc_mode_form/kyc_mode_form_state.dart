import 'dart:ui';

class KycModeFormState {
  final String? selectedMode;
  final String? mobileNumber;
  final String? email;
  final VoidCallback? onEdit;

  const KycModeFormState({
    this.selectedMode,
    this.mobileNumber,
    this.email,
    this.onEdit,
  });

  KycModeFormState copyWith({
    String? selectedMode,
    String? mobileNumber,
    String? email,
    VoidCallback? onEdit,
    Map<String, VoidCallback>? modeActions,
  }) {
    return KycModeFormState(
      selectedMode: selectedMode ?? this.selectedMode,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      email: email ?? this.email,
      onEdit: onEdit ?? this.onEdit,
    );
  }
}
