class LinkYourPartnerAccountState {
  final String partnerId;
  final String password;
  final bool isPasswordValid;
  final bool isLoading;

  const LinkYourPartnerAccountState({
    this.partnerId = '',
    this.password = '',
    this.isPasswordValid = true,
    this.isLoading = false,
  });

  LinkYourPartnerAccountState copyWith({
    String? partnerId,
    String? password,
    bool? isPasswordValid,
    bool? isLoading,
  }) {
    return LinkYourPartnerAccountState(
      partnerId: partnerId ?? this.partnerId,
      password: password ?? this.password,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
