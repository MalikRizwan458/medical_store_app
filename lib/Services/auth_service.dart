import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Register User
  Future<String?> registerUser(
    String email,
    String password,
    String name,
  ) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      String uid = userCredential.user!.uid;

      // Store extra user info in Firestore
      await _db.collection("user").doc(uid).set({
        "uid": uid,
        "name": name,
        "email": email,
        "createdAt": DateTime.now(),
      });

      return "success";
    } catch (e) {
      return e.toString();
    }
  }

  // Login User
  Future<String?> loginUser(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return "success";
    } catch (e) {
      return e.toString();
    }
  }

  // Logout User
  Future<void> logout() async {
    await _auth.signOut();
  }

  // Get Logged User Data
  Future<DocumentSnapshot> getUserData() async {
    String uid = _auth.currentUser!.uid;
    return await _db.collection("user").doc(uid).get();
  }
}
