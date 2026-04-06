import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:resume_builder/controllers/getx_contoller.dart';
import 'package:resume_builder/data/resume_model.dart';
import 'package:resume_builder/views/screens/previewscreen.dart';
import 'package:resume_builder/views/widget/custominput.dart';

import '../../data/education_model.dart';
import '../../data/experience_model.dart';
import '../../data/project_model.dart';

class formScreen extends StatefulWidget{
  @override
  State<formScreen> createState() => _formScreenState();
}

class _formScreenState extends State<formScreen> {
  final formKey= GlobalKey<FormState>();
  final controller = Get.put(resumeController());
  String name="";
  String email="";
  String phone="";
  String summary="";
  List<educationModel> education= [];
  List<projectModel> projects= [];
  List<experienceModel> experience= [];
  List<String> skills= [];
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return  Scaffold(
        appBar: AppBar(title: Center(child: Text("Resume Builder",style: TextStyle(fontWeight: FontWeight.bold),)),backgroundColor: Colors.blue,),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(key: formKey,

            child: Column(
              children: [
                Expanded(child:ListView(
                      children: [
                        customInput(label: "name", onsave: (val)=> name = val, validator: (val) {
                          if (val == null || val.isEmpty) {
                            return "Name is required";
                          }
                          return null;
                        },),
                        customInput(label: "email", onsave: (val)=> email = val,validator: (val) {
                          if (val == null || val.isEmpty) return "Email required";
                          if (!val.contains('@')) return "Invalid email";
                          return null;
                        },),
                        customInput(label: "phone", onsave: (val)=> phone = val,validator: (val) {
                          if (val == null || val.isEmpty) return "Phone required";
                          if (val.length < 10) return "Invalid phone number";
                          return null;
                        },),
                        customInput(label: "summary", onsave: (val)=> summary = val),
                        customInput(label: "skills", onsave: (val)=> skills = val.split(',').map((e) => e.trim()).toList()),

                    customInput(
                      label: "Education (degree|institute|year)",
                      onsave: (val) {
                        education = val.split(',').map((e) {final parts = e.split('|');
                          return educationModel(
                            parts[0].trim(), parts[1].trim(), parts[2].trim(),
                          );
                        }).toList();
                      },
                      validator: (val) {
                        if (val == null || val.isEmpty) return "Education required";

                        final items = val.split(',');
                        for (var item in items) {
                          final parts = item.split('|');
                          if (parts.length != 3) {
                            return "Format: degree|institute|year";
                          }
                        }
                        return null;
                      },

                    ),
                        customInput(
                          label: "Projects (title|description)",
                          onsave: (val) {
                            projects = val.split(',').map((e) {final parts = e.split('|');
                              return projectModel(
                                parts[0].trim(), parts[1].trim(),
                              );
                            }).toList();
                          },
                          validator: (val) {
                            if (val == null || val.isEmpty) return "Projects required";

                            final items = val.split(',');
                            for (var item in items) {
                              final parts = item.split('|');
                              if (parts.length != 2) {
                                return "Format: title|description";
                              }
                            }
                            return null;
                          },
                        ),
                        customInput(
                          label: "Experience (title|description|company|duration)",
                          onsave: (val) {
                            experience = val.split(',').map((e) {
                              final parts = e.split('|');
                              return experienceModel(
                                title: parts[0].trim(),
                                description: parts[1].trim(),
                                company: parts[2].trim(),
                                duration: parts[3].trim(),
                              );
                            }).toList();
                          },
                          validator: (val) {
                            if (val == null || val.isEmpty) return "Experience required";

                            final items = val.split(',');
                            for (var item in items) {
                              final parts = item.split('|');
                              if (parts.length != 4) {
                                return "Format: title|description|company|duration";
                              }
                            }
                            return null;
                          },
                        ),

                      ],
                    ),),
                ElevatedButton(onPressed: (){

                  if(formKey.currentState!.validate()) {
                    formKey.currentState!.save();

                      controller.updateData(
                          resumeModel(name: name, email: email,phone: phone, summary: summary, education: education, projects: projects, skills: skills,experience: experience)
                      );
                      Get.to(() => previewScreen());

                  }
                }, child: Text("Generate"))
              ],
          ),
        )),


    );
  }
}