import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProgressScreen extends StatefulWidget {
  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  final progress = TextEditingController();
  final ref = FirebaseFirestore.instance.collection("progress");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Progress")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: progress),
            ElevatedButton(
              onPressed: () {
                ref.add({
                  "task": progress.text,
                  "date": DateTime.now().toString()
                });
                progress.clear();
              },
              child: Text("Save"),
            ),
            Expanded(
              child: StreamBuilder(
                stream: ref.snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return Container();
                  var docs = snapshot.data!.docs;
                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (_, i) {
                      return ListTile(title: Text(docs[i]["task"]));
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}