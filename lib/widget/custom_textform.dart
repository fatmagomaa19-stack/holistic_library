 import 'package:flutter/material.dart';

class CustomTextform extends StatelessWidget {
  TextEditingController controller=TextEditingController();
  final String label;
  final IconData prefixIcon;
  final IconData? sufixIcon;
  final bool obscure;

  CustomTextform({super.key, required this.controller,required this.label, required this.prefixIcon, this.sufixIcon,  this.obscure=false});
 

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(prefixIcon),
        suffixIcon: Icon(sufixIcon),
        border: OutlineInputBorder(borderRadius: .circular(30))
      ),
      validator: (value) {
        if(value==null|| value.isEmpty){
          return "please enter data";
        }
        else if(label=="Name"&& value.length<3){
          return "Name must be at least 3 char";
        }
          else if(label=="Email"&& !value.contains("@gmail.com")){
          return " enter a valid email";
        }
          else if(label=="Password "&& value.length<8){
          return "Password must be at least 3 char";
        }
      },

    );
  }
}