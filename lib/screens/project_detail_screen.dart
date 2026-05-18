import 'package:flutter/material.dart';

class ProjectDetailScreen extends StatelessWidget {
  final String title;
  final String desc;
  final String tech;
  final String supervisor;
  final String status;
  final String? feedback;

  ProjectDetailScreen({
    required this.title,
    required this.desc,
    required this.tech,
    required this.supervisor,
    required this.status,
    this.feedback,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Project Details")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Title: $title"),
            SizedBox(height: 10),
            Text("Description: $desc"),
            SizedBox(height: 10),
            Text("Technologies: $tech"),
            SizedBox(height: 10),
            Text("Supervisor: $supervisor"),
            SizedBox(height: 10),
            Text("Status: $status"),
            SizedBox(height: 10),
            Text("Feedback: ${feedback ?? "No feedback"}"),
          ],
        ),
      ),
    );
  }
}