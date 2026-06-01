

import 'package:google_sign_in/google_sign_in.dart';

class AuthService {

  final GoogleSignIn _googleSignIn =
  GoogleSignIn();

  Future<GoogleSignInAccount?>
  signIn() async {

    try {

      return await _googleSignIn.signIn();

    } catch (_) {

      return null;

    }

  }

  Future<void> signOut() async {

    await _googleSignIn.signOut();

  }
}