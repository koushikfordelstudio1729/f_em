// import 'package:flutter_appauth/flutter_appauth.dart';

// class AuthRemoteDatasource {
//   final FlutterAppAuth appAuth;

//   AuthRemoteDatasource({required this.appAuth});

//   Future<Map<String, dynamic>> signInWithO365() async{
//       const clientId = 'be974659-2378-48fa-9332-b5332ccffb40';
//       const redirectUrl = 'https://emsignerflutter.firebaseapp.com/__/auth/handler';
//       const tenantId = '11219a1f-9e62-4056-8ee2-d013be03405f';
//       const discoveryUrl = 'https://login.microsoftonline.com/$tenantId/v2.0/.well-known/openid-configuration';

//       final AuthorizationTokenResponse? result = await appAuth.authorizeAndExchangeCode(
//       AuthorizationTokenRequest(
//         clientId,
//         redirectUrl,
//         discoveryUrl: discoveryUrl,
//         scopes: ['openid', 'profile', 'User.Read'],
//       ),
//     );

//     if (result != null) {
//       return {
//         'accessToken': result.accessToken,
//         'idToken': result.idToken,
//       };
//     } else {
//       throw Exception('Authentication failed');
//     }
  
//   }

// }