import 'package:flutter/material.dart';
import 'package:flutter_holistic_weather/provider/auth_provider.dart';
import 'package:flutter_holistic_weather/screen/login_screen.dart';
import 'package:flutter_holistic_weather/widget/custom_textform.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatelessWidget {
  TextEditingController name=  TextEditingController();
    TextEditingController email=  TextEditingController();
      TextEditingController phone=  TextEditingController();
        TextEditingController password=  TextEditingController();
        GlobalKey<FormState> fromkey=   GlobalKey<FormState>();
  SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providerobj=context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
        title: Text("SignUp Page"),
      ),
      body: Form(
        key: fromkey,
        child: Column(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            CircleAvatar(child: Icon(Icons.person_add,size:60),),
            SizedBox(height: 20,),
            CustomTextform(controller: name, label: "Name", prefixIcon: Icons.person),
             SizedBox(height: 10,),
             CustomTextform(controller: email, label: "Email", prefixIcon: Icons.email),
              SizedBox(height: 10,),
              CustomTextform(controller: phone, label: "Phone", prefixIcon: Icons.phone),
               SizedBox(height: 10,),
               CustomTextform(controller: password, label: "Password", prefixIcon: Icons.lock,sufixIcon: Icons.visibility,obscure: true,),
                SizedBox(height: 20,),
                Center(
                  child: ElevatedButton(onPressed: ()async{
                    if(fromkey.currentState!.validate()){
                      final success=await providerobj.registerpro(name: name.text, email: email.text, phone: phone.text, password: password.text);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(providerobj.auth?.message??''),backgroundColor:  success? Colors.green:Colors.red,));
                      if(success){
                        Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginScreen()));
                      }
                    }
                  }, child: Text("Sign Up",style: TextStyle(fontWeight: .bold,color: Colors.white),),style: ElevatedButton.styleFrom(backgroundColor: Colors.orange,shape: RoundedRectangleBorder(borderRadius: .circular(30))),),
                ),
                SizedBox(height: 30,),
                Row(
                   crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            Text("Already have account ? ",style: TextStyle(color: Colors.grey.shade400),),
            GestureDetector(
              onTap: (){
                Navigator.push(context,MaterialPageRoute(builder: (context)=> LoginScreen()));
              },
              child:Text("Login",style: TextStyle(fontWeight: .bold,color: Colors.red),)
            )
          ],  
                )
          ],
        )),
    );
  }
}