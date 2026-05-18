class ProjectModel {
  String id;
  String title;
  String description;
  String technologies;
  String supervisor;
  String status;
  String? feedback;

  ProjectModel({
    required this.id,
    required this.title,
    required this.description,
    required this.technologies,
    required this.supervisor,
    required this.status,
    this.feedback,
  });

  factory ProjectModel.fromMap(String id, Map<String, dynamic> map) {
    return ProjectModel(
      id: id,
      title: map["title"] ?? "",
      description: map["description"] ?? "",
      technologies: map["technologies"] ?? "",
      supervisor: map["supervisor"] ?? "",
      status: map["status"] ?? "",
      feedback: map["feedback"],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "title": title,
      "description": description,
      "technologies": technologies,
      "supervisor": supervisor,
      "status": status,
      "feedback": feedback
    };
  }
}