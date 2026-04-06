import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resume_builder/controllers/getx_contoller.dart';
import '../../services/pdf_services.dart';

class previewScreen extends StatefulWidget{
  @override
  State<previewScreen> createState() => _previewScreenState();
}

class _previewScreenState extends State<previewScreen> {
  final controller = Get.find<resumeController>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Preview")),
        actions: [
          IconButton(onPressed: (){Get.back();},
            icon: Icon(Icons.edit),
          )
        ],
      ),

      body: Obx(() {
        final data = controller.resume.value;

        if (data == null) {
          return const Center(child: Text("No Data"));
        } else {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Expanded(
                  child: Card(elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListView(
                      padding: EdgeInsets.all(16),
                      children: [
                        Center(
                          child: Column(
                            children: [
                              Text(data.name, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(data.email),
                              Text(data.phone),
                            ],
                          ),
                        ),
                        SizedBox(height: 15),
                        Divider(thickness: 1.5),
                        if (data.summary.isNotEmpty) ...[sectionTitle("Summary"), Text(data.summary),
                          SizedBox(height: 10),
                        ],
                        if (data.education.isNotEmpty) ...[sectionTitle("Education"),
                          Column(crossAxisAlignment: CrossAxisAlignment.start,
                            children: data.education.map((edu) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                child: Text(
                                  "• ${edu.degree} - ${edu.institute} (${edu.year})",
                                ),
                              );
                            }).toList(),
                          ),
                          SizedBox(height: 10),
                        ],
                        if (data.skills.isNotEmpty) ...[
                          sectionTitle("Skills"),
                          Wrap(spacing: 8, runSpacing: 6,
                            children: data.skills.map((skill) {
                              return Chip(
                                label: Text(skill),
                                backgroundColor: Colors.blue.shade50,
                              );
                            }).toList(),
                          ),
                          SizedBox(height: 10),
                        ],
                        if (data.projects.isNotEmpty) ...[sectionTitle("Projects"),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: data.projects.map((proj) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("• ${proj.title}", style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    Text("  ${proj.description}"),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                          SizedBox(height: 10),
                        ],
                        if (data.experience.isNotEmpty) ...[sectionTitle("Experience"),
                          Column(crossAxisAlignment: CrossAxisAlignment.start,
                            children: data.experience.map((exp) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("• ${exp.title} (${exp.company})", style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    Text("  ${exp.description}"),
                                    Text("  Duration: ${exp.duration}", style: TextStyle(color: Colors.grey),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ],

                      ],
                    ),
                  ),
                ),

                SizedBox(height: 10),

                ElevatedButton.icon(
                  icon: const Icon(Icons.picture_as_pdf),
                  label: const Text("Export PDF"),
                  onPressed: () => PdfService.generate(data),
                )

              ],
            ),
          );
        }
      }),
    );
  }


  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    );
  }
}