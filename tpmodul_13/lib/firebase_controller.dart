import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseController {
  final CollectionReference users =
      FirebaseFirestore.instance.collection('users');

  Stream<QuerySnapshot> StreamUsers() {
    return users.orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> createUsers(String name, String description) async {
    await users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}
