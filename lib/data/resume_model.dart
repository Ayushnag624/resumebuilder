import 'package:resume_builder/data/education_model.dart';

import 'package:resume_builder/data/project_model.dart';

import 'experience_model.dart';

class resumeModel {
  String name;
  String email;
  String phone;
  String summary;
  List<educationModel> education;
 List<projectModel> projects;
  List<experienceModel> experience;
  List<String> skills;

 resumeModel({
  required this.name, required this.email, required this.phone, required this.summary, required this.education, required this.projects,required this.experience, required this.skills,
 });
}