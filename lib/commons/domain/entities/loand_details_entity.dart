class LoanDetailsEntity {
  final String? loanNo;
  final String? sanctionNo;
  final String? registrationType;
  final String? installmentAmount;
  final String? sanctionAmount;
  final DateTime? sanctionDate;
  final String? rateOfInterest;
  final String? accountStatus;
  final String? fundingStatus;
  final String? loanTenure;
  final String? facilityNameOfTheLoan;
  final String? creditSubType;

  LoanDetailsEntity({
    this.loanNo,
    this.sanctionNo,
    this.registrationType,
    this.installmentAmount,
    this.sanctionAmount,
    this.sanctionDate,
    this.rateOfInterest,
    this.accountStatus,
    this.fundingStatus,
    this.loanTenure,
    this.facilityNameOfTheLoan,
    this.creditSubType,
  });

  // CopyWith method to create a new instance with optional parameter updates
  LoanDetailsEntity copyWith({
    String? loanNo,
    String? sanctionNo,
    String? registrationType,
    String? installmentAmount,
    DateTime? sanctionDate,
    String? rateOfInterest,
    String? accountStatus,
    String? fundingStatus,
    String? loanTenure,
    String? facilityNameOfTheLoan,
    String? creditSubType,
    String? sanctionAmount,
  }) {
    return LoanDetailsEntity(
      loanNo: loanNo ?? this.loanNo,
      sanctionNo: sanctionNo ?? this.sanctionNo,
      registrationType: registrationType ?? this.registrationType,
      installmentAmount: installmentAmount ?? this.installmentAmount,
      sanctionDate: sanctionDate ?? this.sanctionDate,
      rateOfInterest: rateOfInterest ?? this.rateOfInterest,
      accountStatus: accountStatus ?? this.accountStatus,
      fundingStatus: fundingStatus ?? this.fundingStatus,
      loanTenure: loanTenure ?? this.loanTenure,
      facilityNameOfTheLoan:
          facilityNameOfTheLoan ?? this.facilityNameOfTheLoan,
      creditSubType: creditSubType ?? this.creditSubType,
      sanctionAmount: sanctionAmount ?? this.sanctionAmount,
    );
  }

  @override
  String toString() {
    return 'LoanDetails(loanNo: $loanNo, sanctionNo: $sanctionNo, '
        'registrationType: $registrationType, installmentAmount: $installmentAmount, '
        'sanctionDate: $sanctionDate, rateOfInterest: $rateOfInterest, '
        'accountStatus: $accountStatus, fundingStatus: $fundingStatus, '
        'loanTenure: $loanTenure, facilityNameOfTheLoan: $facilityNameOfTheLoan, '
        'creditSubType: $creditSubType)';
  }
}
