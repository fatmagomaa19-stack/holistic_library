import 'package:flutter/material.dart';
import 'package:holistic_library/provider/auth_provider.dart';
import 'package:holistic_library/screen/login_screen.dart';
import 'package:holistic_library/widget/custom_textform.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatelessWidget {
    TextEditingController name = TextEditingController();
  TextEditingController email= TextEditingController();
    TextEditingController phone= TextEditingController();
  TextEditingController password =TextEditingController();
  GlobalKey<FormState> fromKey=  GlobalKey<FormState>();
  SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providerobj= context.read<AuthProvider>();
    return Scaffold(
      appBar:  AppBar(
        backgroundColor: Colors.brown,
        centerTitle: true,
        title: Text("SignUp Page"),
      ),
      body: Form(
        key:fromKey,
        child: Center(child: Column(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            Text("Register",style: TextStyle(color: Colors.black,fontWeight: .bold,fontSize: 23),)  ,
            SizedBox(height: 10,),
                 CustomTextform(controller: name, label: "Name", prefixIcon: Icons.person),

            SizedBox(height: 5,),
            CustomTextform(controller: email, label: "Email", prefixIcon: Icons.email),
             SizedBox(height: 5,),
             CustomTextform(controller: phone, label: "Phone", prefixIcon: Icons.phone),
             SizedBox(height: 5,),
            CustomTextform(controller: password, label: "Password", prefixIcon: Icons.lock,sufixIcon: Icons.visibility,obscure: true,),
             SizedBox(height: 10,), 
             Center(
               child: ElevatedButton(onPressed:() async{
               if(fromKey.currentState!.validate()){
                    final success= await providerobj.registerpro(name: name.text, email: email.text, phone: phone.text, password: password.text);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(providerobj.auth?.message?? ''),backgroundColor:  success? Colors.green:Colors.red,));
                    if(success){
                      Navigator.push(context, MaterialPageRoute(builder: (context) =>  LoginScreen()));
                    }
               }
               } 
               , child: Text("Signup",style: TextStyle(color: Colors.white,fontWeight: .bold),),style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: .circular(30)),backgroundColor: Colors.brown),),
             ),
             SizedBox(height: 10,), 
             Row(
               crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            Text("Already have Account ?",style: TextStyle(color: Colors.grey.shade600),),
            GestureDetector(
              onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen ()));
        
              },
              child: Text("Login",style: TextStyle(color: Colors.red,fontWeight: .bold),),
            )
          ],
             )
          ],
        ))),
    );
  }
}