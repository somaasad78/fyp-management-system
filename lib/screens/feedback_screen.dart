import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FeedbackScreen extends StatelessWidget {
  final CollectionReference projects =
      FirebaseFirestore.instance.collection("projects");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Feedback")),
      body: StreamBuilder(
        stream: projects.snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final data = docs[i];

              return Card(
                child: ListTile(
                  title: Text(data["title"]),
                  subtitle: Text(
                    data.data().toString().contains("feedback")
                        ? data["feedback"]
                        : "No feedback yet",
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}