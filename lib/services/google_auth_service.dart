// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';

// class GoogleAuthService {
//   static final GoogleSignIn _googleSignIn = GoogleSignIn(
//     scopes: [
//       'email',
//       'profile',
//     ],
//   );

//   static Future<User?> signInWithGoogle() async {
//     final googleUser = await _googleSignIn.signIn();
//     if (googleUser == null) return null;

//     final googleAuth = await googleUser.authentication;

//     final credential = GoogleAuthProvider.credential(
//       accessToken: googleAuth.accessToken,
//       idToken: googleAuth.idToken,
//     );

//     final userCred = await FirebaseAuth.instance.signInWithCredential(
//       credential,
//     );

//     return userCred.user;
//   }
// }
