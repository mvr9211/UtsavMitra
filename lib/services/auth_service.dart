/*
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final GoogleSignIn _googleSignIn = GoogleSignIn();

  //--------------------------------------------------
  // Google Sign In
  //--------------------------------------------------

  Future<UserCredential?> signInWithGoogle() async {

    try {

      final GoogleSignInAccount? googleUser =
          await _googleSignIn.signIn();

      if (googleUser == null) {
        return null;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential =
          GoogleAuthProvider.credential(

        accessToken: googleAuth.accessToken,

        idToken: googleAuth.idToken,

      );

      final UserCredential userCredential =
          await _auth.signInWithCredential(
        credential,
      );

      await _createUserDocument(
        userCredential.user!,
      );

      return userCredential;

    } catch (e) {

      rethrow;

    }

  }

  //--------------------------------------------------
// Create Firestore Document
//--------------------------------------------------

Future<void> _createUserDocument(User user) async {

  final docRef = FirebaseFirestore.instance
      .collection("mandals")
      .doc(user.uid);

  final doc = await docRef.get();

  if (doc.exists) {
    return;
  }

  await docRef.set({

    "mandalName": user.displayName ?? "New Mandal",

    "address": "",

    "email": user.email ?? "",

    "photoURL": user.photoURL ?? "",

    "loginType": "google",

    "createdAt": FieldValue.serverTimestamp(),

  });

}


}

*/