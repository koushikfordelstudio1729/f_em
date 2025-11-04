class LoginAuthenticationEntity {
  final String? loginType;
  final int? loginId;
  final int? subscriberId;

  LoginAuthenticationEntity({this.loginType, this.loginId, this.subscriberId});

  @override
  String toString() {
    return 'LoginAuthenticationEntity(loginType: $loginType, loginId: $loginId, subscriberId: $subscriberId)';
  }

  Map<String, dynamic> toJson(){
    return{
      'loginType': loginType,
      'loginId': loginId,
      'subscriberId': subscriberId
    };
  }

  factory LoginAuthenticationEntity.fromJson(Map<String, dynamic> json){
    return LoginAuthenticationEntity(
        loginType: json['loginType'],
        loginId: json['loginId'],
        subscriberId: json['subscriberId'],
    );
  }

}