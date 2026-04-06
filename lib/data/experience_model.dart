import 'package:resume_builder/data/project_model.dart';

class experienceModel extends projectModel {
  final String company;
  final String duration;

  experienceModel({
    required String title,
    required String description,
    required this.company,
    required this.duration,
  }) : super(title, description);
}