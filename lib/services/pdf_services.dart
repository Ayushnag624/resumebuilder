import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pd;
import 'package:printing/printing.dart';
import '../data/resume_model.dart';

class PdfService {
  static Future<void> generate(resumeModel data) async {
    final pdf = pd.Document();

    pdf.addPage(
      pd.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) => pd.Padding(
          padding: const pd.EdgeInsets.all(20),
          child: pd.Column(
            crossAxisAlignment: pd.CrossAxisAlignment.start,
            children: [pd.Center(child: pd.Column(children: [
                    pd.Text(data.name, style: pd.TextStyle(fontSize: 24, fontWeight: pd.FontWeight.bold,
                      ),
                    ),
                    pd.SizedBox(height: 5),
                    pd.Text(data.email, style: pd.TextStyle(fontSize: 12)),
                    pd.Text(data.phone, style: pd.TextStyle(fontSize: 12)),
                  ],
                ),
              ),
              pd.SizedBox(height: 10),
              pd.Divider(),
              if (data.summary.isNotEmpty) ...[sectionTitle("Summary"), pd.Text(data.summary, style: pd.TextStyle(fontSize: 12)), pd.SizedBox(height: 8),
              ],
              if (data.education.isNotEmpty) ...[
                sectionTitle("Education"),
                ...data.education.map((edu) => pd.Padding(
                  padding: const pd.EdgeInsets.symmetric(vertical: 2),
                  child: pd.Text("• ${edu.degree} - ${edu.institute} (${edu.year})",
                    style: pd.TextStyle(fontSize: 12),
                  ),
                )),
                pd.SizedBox(height: 8),
              ],
              if (data.skills.isNotEmpty) ...[sectionTitle("Skills"),
                pd.Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: data.skills.map((skill) {
                    return pd.Container(
                      padding: const pd.EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: pd.BoxDecoration(
                        border: pd.Border.all(color: PdfColors.blue),
                        borderRadius: pd.BorderRadius.circular(4),
                      ),
                      child: pd.Text(skill, style: pd.TextStyle(fontSize: 10)),
                    );
                  }).toList(),
                ),
                pd.SizedBox(height: 8),
              ],
              if (data.projects.isNotEmpty) ...[
                sectionTitle("Projects"),
                ...data.projects.map((proj) => pd.Padding(
                  padding: const pd.EdgeInsets.symmetric(vertical: 2),
                  child: pd.Column(
                    crossAxisAlignment: pd.CrossAxisAlignment.start,
                    children: [
                      pd.Text(
                        "• ${proj.title}", style: pd.TextStyle(fontWeight: pd.FontWeight.bold, fontSize: 12,
                        ),
                      ),
                      pd.Text(proj.description, style: pd.TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                )),
                pd.SizedBox(height: 8),
              ],
              if (data.experience.isNotEmpty) ...[sectionTitle("Experience"),
                ...data.experience.map((exp) => pd.Padding(
                  padding: const pd.EdgeInsets.symmetric(vertical: 2),
                  child: pd.Column(
                    crossAxisAlignment: pd.CrossAxisAlignment.start,
                    children: [
                      pd.Text(
                        "• ${exp.title} (${exp.company})",
                        style: pd.TextStyle(fontWeight: pd.FontWeight.bold, fontSize: 12,
                        ),
                      ),
                      pd.Text(exp.description, style: pd.TextStyle(fontSize: 11),
                      ),
                      pd.Text("Duration: ${exp.duration}", style: pd.TextStyle(fontSize: 10, color: PdfColors.grey,
                        ),
                      ),
                    ],
                  ),
                )),
              ],

            ],
          ),
        ),
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) => pdf.save(),
    );
  }


  static pd.Widget sectionTitle(String title) {
    return pd.Padding(padding: const pd.EdgeInsets.symmetric(vertical: 6),
      child: pd.Text(title, style: pd.TextStyle(fontSize: 16, fontWeight: pd.FontWeight.bold, color: PdfColors.blue,
        ),
      ),
    );
  }
}