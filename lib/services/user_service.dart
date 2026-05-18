import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final CollectionReference users =
      FirebaseFirestore.instance.collection("users");

  Future<String> getUserRole(String uid) async {
    DocumentSnapshot doc = await users.doc(uid).get();
    return doc["role"];
  }

  Future<Map<String, dynamic>> getUserData(String uid) async {
    DocumentSnapshot doc = await users.doc(uid).get();
    return doc.data() as Map<String, dynamic>;
  }
}