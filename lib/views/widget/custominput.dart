import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class customInput extends StatelessWidget{
  final String label;
  final Function(String) onsave;
  final String? Function(String?)? validator;
  const customInput({
    super.key,
    required this.label,
    required this.onsave,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
           decoration: InputDecoration(
             labelText: label,
             filled: true,

             border: OutlineInputBorder(
               borderRadius:BorderRadius.circular(10),


             ),

           ),validator:  validator,
        onSaved: (val)=> onsave(val!),
      ),
    );
  }

}