class SubscriberIdpEntity {
  final String? Issuer;
  final String? loginURL;
  final String? loginRequest;
  final String? logoutURL; 
  final String? logoutRequest;

  SubscriberIdpEntity({this.Issuer, this.loginURL, this.loginRequest, this.logoutURL, this.logoutRequest});

  @override
  String toString() {
    return 'SubscriberIdpEntity(issuer: $Issuer, loginURL: $loginURL, loginRequest: $loginRequest, logoutURL: $logoutURL, logoutRequest: $logoutRequest)';
  }
  Map<String, dynamic> toJson(){
    return{
        'issuer': Issuer,
        'loginURL': loginURL,
        'loginRequest': loginRequest,
        'logoutURL': logoutURL,
        'logoutRequest': logoutRequest,
    };
  }
  factory SubscriberIdpEntity.fromJson(Map<String, dynamic> json){
    return SubscriberIdpEntity(
      Issuer: json['Issuer'],
      loginURL: json['loginURL'],
      loginRequest: json['loginRequest']
    );
  }
}