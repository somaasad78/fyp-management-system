import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference projects =
      FirebaseFirestore.instance.collection('projects');

  Future addProject(
      String title,
      String desc,
      String tech,
      String supervisor,
      String status) async {

    await projects.add({
      'title': title,
      'description': desc,
      'technologies': tech,
      'supervisor': supervisor,
      'status': status
    });
  }

  Stream<QuerySnapshot> getProjects() {
    return projects.snapshots();
  }

  Future deleteProject(String id) async {
    await projects.doc(id).delete();
  }

  Future updateProject(
      String id,
      String status) async {

    await projects.doc(id).update({
      'status': status
    });
  }
}