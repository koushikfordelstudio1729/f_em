class BulkDscRequestState {
  final String name;
  final String company;
  final String? country;
  final String? quantity;
  final String mobile;
  final String email;
  final String comments;
  final bool isUserDataLoading;
  final bool isSubmitting;
  final String countryCode;

  const BulkDscRequestState({
    this.name = '',
    this.company = '',
    this.country = 'India',
    this.quantity,
    this.mobile = '',
    this.email = '',
    this.countryCode = '+91',
    this.comments = '',
    this.isUserDataLoading = false,
    this.isSubmitting = false,
  });

  BulkDscRequestState copyWith({
    String? name,
    String? company,
    String? country,
    String? quantity,
    String? mobile,
    String? email,
    String? comments,
    bool? isUserDataLoading,
    bool? isSubmitting,
    String? countryCode,
    bool? isFormValid,
  }) {
    return BulkDscRequestState(
      name: name ?? this.name,
      company: company ?? this.company,
      country: country ?? this.country,
      quantity: quantity ?? this.quantity,
      mobile: mobile ?? this.mobile,
      email: email ?? this.email,
      comments: comments ?? this.comments,
      isUserDataLoading: isUserDataLoading ?? this.isUserDataLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      countryCode: countryCode ?? this.countryCode,
    );
  }
}
