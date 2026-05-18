import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_screen.dart';

class SupervisorDashboard extends StatelessWidget {
  final CollectionReference projects =
      FirebaseFirestore.instance.collection("projects");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Supervisor Dashboard"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
                (route) => false,
              );
            },
          )
        ],
      ),
      body: StreamBuilder(
        stream: projects.snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return CircularProgressIndicator();
          var docs = snapshot.data!.docs;
          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              var data = docs[i];
              return Card(
                child: ListTile(
                  title: Text(data["title"]),
                  subtitle: Text(data["status"]),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.check, color: Colors.green),
                        onPressed: () {
                          projects.doc(data.id).update({"status": "Approved"});
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.close, color: Colors.red),
                        onPressed: () {
                          projects.doc(data.id).update({"status": "Rejected"});
                        },
                      ),
                    ],
                  ),
                  onTap: () {
                    TextEditingController feedback = TextEditingController();
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text("Feedback"),
                        content: TextField(controller: feedback),
                        actions: [
                          TextButton(
                            onPressed: () {
                              projects.doc(data.id).update({
                                "feedback": feedback.text
                              });
                              Navigator.pop(context);
                            },
                            child: Text("Send"),
                          )
                        ],
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}