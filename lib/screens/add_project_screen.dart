import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class AddProjectScreen extends StatelessWidget {

  final title = TextEditingController();
  final desc = TextEditingController();
  final tech = TextEditingController();
  final supervisor = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Project")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(controller: title,
              decoration: InputDecoration(labelText: "Title")),

            TextField(controller: desc,
              decoration: InputDecoration(labelText: "Description")),

            TextField(controller: tech,
              decoration: InputDecoration(labelText: "Technologies")),

            TextField(controller: supervisor,
              decoration: InputDecoration(labelText: "Supervisor")),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await FirestoreService().addProject(
                  title.text,
                  desc.text,
                  tech.text,
                  supervisor.text,
                  "Pending",
                );

                Navigator.pop(context);
              },
              child: Text("Submit"),
            )
          ],
        ),
      ),
    );
  }
}