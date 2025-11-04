// import 'package:google_sign_in/google_sign_in.dart';

// class GoogleAuthRemoteDatasource {
//   final GoogleSignIn googleSignIn;
//   GoogleAuthRemoteDatasource({required this.googleSignIn});
//   Future<Map<String, dynamic>> signInwithGoogle() async{
//     final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
//     if(googleUser == null){
//       throw Exception('Google sign-in cancelled');
//     }
//     final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
//     return{
//       'accessToken': googleAuth.accessToken,
//     };

//   }

//   Future<void> googleSignOut() async{
//       await googleSignIn.signOut();
//   }
// }