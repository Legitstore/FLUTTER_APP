import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String?> signup({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      // Create user
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      // Get UID safely
      final String uid = userCredential.user!.uid;

      // Save user data
      await _firestore.collection("users").doc(uid).set({
        "name": name.trim(),
        "email": email.trim(),
        "role": role,
        "uid": uid,
        "createdAt": FieldValue.serverTimestamp(),
      });

      return null; // success
    } catch (e) {
      return e.toString(); // send error
    }
  }





   Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      // Create user
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      DocumentSnapshot userDoc = await _firestore.collection("users").doc(userCredential.user!.uid).get();

      return userDoc["role"]; // success
    } catch (e) {
      return e.toString(); // send error
    }
  }

  signOut() async {
    _auth.signOut();
  }



}















// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class AuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   Future <String?> signup({
//     required String name,
//     required String email,
//     required String password,
//     required String role,
//   }) async {
//     try {
//       UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email.trim(), password: password.trim(),
//       );

//       await _firestore.collection("user").doc(userCredential.user.uid).set({
//         "name": name.trim(), "email": email.trim(),
//         "role":role,
//         }
//       );
//       return null;
//     } catch (e){
//       return e.toString();
//     }
//   }
// }