import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import 'add_project_screen.dart';
import 'project_detail_screen.dart';
import 'profile_screen.dart';
import 'progress_screen.dart';
import 'feedback_screen.dart';
import '../models/project_model.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Student Dashboard"),
        actions: [
          IconButton(
            icon: Icon(Icons.feedback),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FeedbackScreen()),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProfileScreen()),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.timeline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProgressScreen()),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddProjectScreen()),
          );
        },
      ),
      body: StreamBuilder(
        stream: FirestoreService().getProjects(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.docs;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (_, i) {
             final project = ProjectModel.fromMap(
  data[i].id,
  data[i].data() as Map<String, dynamic>,
);

              return Card(
                child: ListTile(
                  title: Text(project.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Status: ${project.status}"),
                      if (project.feedback != null)
                        Text("Feedback: ${project.feedback}")
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProjectDetailScreen(
                          title: project.title,
                          desc: project.description,
                          tech: project.technologies,
                          supervisor: project.supervisor,
                          status: project.status,
                          feedback: project.feedback,
                        ),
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