import '../../../../commons/utils/utils.dart';

class DisposableEmailResponse {
   bool? valid;
  bool? block;
  bool? disposable;
  bool? emailForwarder;
  String? domain;
  String? text;
  String? reason;
  int? risk;
  String? mxHost;
  // List<Null>? possibleTypo;
  String? mxIp;
  String? mxInfo;
  String? lastChangedAt;

  DisposableEmailResponse({
    required this.valid,
    required this.block,
    required this.disposable,
    required this.emailForwarder,
    required this.domain,
    required this.text,
    required this.reason,
    required this.risk,
    required this.mxHost,
    // required this.possibleTypo,
    required this.mxIp,
    required this.mxInfo,
    required this.lastChangedAt,
  });

  factory DisposableEmailResponse.fromJson(Map<String, dynamic> json) {
    return DisposableEmailResponse(
    valid: Utils.getValue<bool>(json, 'valid'), 
    block: Utils.getValue<bool>(json, 'block'), 
    disposable: Utils.getValue<bool>(json, 'disposable'), 
    emailForwarder: Utils.getValue<bool>(json, 'email_forwarder'),
    domain: Utils.getValue<String>(json, 'domain'), 
    text: Utils.getValue<String>(json, 'text'), 
    reason: Utils.getValue<String>(json, 'reason'), 
    risk: Utils.getValue<int>(json, 'risk'), 
    mxHost: Utils.getValue<String>(json, 'mx_host'), 
    // possibleTypo: Utils.getValue<List<dy>(json, 'possible_typo'), 
    mxIp: Utils.getValue<String>(json, 'mx_ip'), 
    mxInfo: Utils.getValue<String>(json, 'mx_info'), 
    lastChangedAt: Utils.getValue<String>(json, 'last_changed_at'), 
    );
  }
   @override
  String toString(){
    return 'DisposableEmailResponse(Valid: $valid, block: $block, disposable: $disposable, emailForwarder: $emailForwarder, domain: $domain, text: $text, reason: $reason, risk: $risk, mxHost: $mxHost, mxIp: $mxIp, mxInfo: $mxInfo, lastChangedAt: $lastChangedAt)';
  }
}