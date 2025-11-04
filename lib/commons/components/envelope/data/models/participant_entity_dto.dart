class ParticipantEntityDTO {
  final String? prtcptenttyId;
  final String fulnm;
  final String cntrprtycntnm;
  final String? cntrprtyaddr;
  final String reltocntrct;
  final String emlid;
  final String cntrprtycntmobno;
  final String panno;
  final String ovdtype;
  final String ovdid;
  final String doi;
  final String lglcnstn;
  final String partytyp;

  ParticipantEntityDTO({
    this.prtcptenttyId,
    required this.fulnm,
    required this.cntrprtycntnm,
    this.cntrprtyaddr,
    required this.reltocntrct,
    required this.emlid,
    required this.cntrprtycntmobno,
    required this.panno,
    required this.ovdtype,
    required this.ovdid,
    required this.doi,
    required this.lglcnstn,
    required this.partytyp,
  });

  Map<String, dynamic> toJson() => {
        if (prtcptenttyId != null) 'prtcptenttyId': prtcptenttyId,
        'fulnm': fulnm,
        'cntrprtycntnm': cntrprtycntnm,
        'cntrprtyaddr': cntrprtyaddr,
        'reltocntrct': reltocntrct,
        'emlid': emlid,
        'cntrprtycntmobno': cntrprtycntmobno,
        'panno': panno,
        'ovdtype': ovdtype,
        'ovdid': ovdid,
        'doi': doi,
        'lglcnstn': lglcnstn,
        'partytyp': partytyp,
      };

  factory ParticipantEntityDTO.fromJson(Map<String, dynamic> json) {
    return ParticipantEntityDTO(
      prtcptenttyId: json['prtcptenttyId'] as String,
      fulnm: json['fulnm'] as String,
      cntrprtycntnm: json['cntrprtycntnm'] as String,
      cntrprtyaddr: json['cntrprtyaddr'] as String?,
      reltocntrct: json['reltocntrct'] as String,
      emlid: json['emlid'] as String,
      cntrprtycntmobno: json['cntrprtycntmobno'] as String,
      panno: json['panno'] as String,
      ovdtype: json['ovdtype'] as String,
      ovdid: json['ovdid'] as String,
      doi: json['doi'] as String,
      lglcnstn: json['lglcnstn'] as String,
      partytyp: json['partytyp'] as String,
    );
  }
}
