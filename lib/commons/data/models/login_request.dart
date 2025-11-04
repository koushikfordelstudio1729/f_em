class LoginRequest {
  final String? UserName;
  final String? Password;
  final String? office365AccessToken;
  final String? googleAccessToken;

  LoginRequest({this.UserName, this.Password, this.office365AccessToken, this.googleAccessToken});
}