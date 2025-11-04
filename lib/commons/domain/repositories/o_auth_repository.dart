abstract class OAuthRepository {
  Future<String> generateAccessTokenFromGoogleOAuth();

  Future<String> generateAccessTokenFromMicrosoftOAuth();
}
