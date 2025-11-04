class SetupCredentialsState {
  final String setupUsername;
  final String setupPin;
  final String confirmPin;

  const SetupCredentialsState({
    this.setupUsername = '',
    this.setupPin = '',
    this.confirmPin = '',
  });

  SetupCredentialsState copyWith({
    String? setupUsername,
    String? setupPin,
    String? confirmPin,
  }) {
    return SetupCredentialsState(
      setupUsername: setupUsername ?? this.setupUsername,
      setupPin: setupPin ?? this.setupPin,
      confirmPin: confirmPin ?? this.confirmPin,
    );
  }

  @override
  String toString() {
    return 'SetupCredentialsState(setupUsername: $setupUsername, setupPin: $setupPin, confirmPin: $confirmPin)';
  }
}
