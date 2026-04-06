import 'package:get/get.dart';

import '../data/resume_model.dart';

class resumeController extends GetxController{
  final resume= Rxn<resumeModel>();

  void updateData(resumeModel data){
     resume.value= data;
  }

}