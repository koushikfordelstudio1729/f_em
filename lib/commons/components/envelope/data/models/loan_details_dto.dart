class LoanDetailsDTO {
  final String dtofsnctn;
  final String emiamt;
  final String rtofint;
  final String snctnamt;
  final String tenure;
  final String ntrofcrdt;
  final String isacctclosed;
  final String fundtyp;
  final String currofsanc;
  final String crdtsubtyp;
  final String fcltynm;

  LoanDetailsDTO({
    required this.dtofsnctn,
    required this.emiamt,
    required this.rtofint,
    required this.snctnamt,
    required this.tenure,
    required this.ntrofcrdt,
    required this.isacctclosed,
    required this.fundtyp,
    required this.currofsanc,
    required this.crdtsubtyp,
    required this.fcltynm,
  });

  Map<String, dynamic> toJson() => {
        'dtofsnctn': dtofsnctn,
        'emiamt': emiamt,
        'rtofint': rtofint,
        'snctnamt': snctnamt,
        'tenure': tenure,
        'ntrofcrdt': ntrofcrdt,
        'isacctclosed': isacctclosed,
        'fundtyp': fundtyp,
        'currofsanc': currofsanc,
        'crdtsubtyp': crdtsubtyp,
        'fcltynm': fcltynm,
      };

  factory LoanDetailsDTO.fromJson(Map<String, dynamic> json) {
    return LoanDetailsDTO(
      dtofsnctn: json['dtofsnctn'] as String,
      emiamt: json['emiamt'] as String,
      rtofint: json['rtofint'] as String,
      snctnamt: json['snctnamt'] as String,
      tenure: json['tenure'] as String,
      ntrofcrdt: json['ntrofcrdt'] as String,
      isacctclosed: json['isacctclosed'] as String,
      fundtyp: json['fundtyp'] as String,
      currofsanc: json['currofsanc'] as String,
      crdtsubtyp: json['crdtsubtyp'] as String,
      fcltynm: json['fcltynm'] as String,
    );
  }
}
