import 'package:equatable/equatable.dart';

enum BiometricStatus {
  initial,
  loading,
  available,
  unavailable,
  enabled,
  disabled,
  authenticated,
  unauthenticated,
  error,
}

class BiometricState extends Equatable {
  final BiometricStatus status;
  final bool? isAvailable;
  final bool? isEnabled;
  final String? errorMessage;

  const BiometricState({
    this.status = BiometricStatus.initial,
    this.isAvailable,
    this.isEnabled,
    this.errorMessage,
  });

  BiometricState copyWith({
    BiometricStatus? status,
    bool? isAvailable,
    bool? isEnabled,
    String? errorMessage,
  }) {
    return BiometricState(
      status: status ?? this.status,
      isAvailable: isAvailable ?? this.isAvailable,
      isEnabled: isEnabled ?? this.isEnabled,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, isAvailable, isEnabled, errorMessage];
}
