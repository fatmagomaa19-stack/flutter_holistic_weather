import 'package:flutter/material.dart';
import 'package:flutter_holistic_weather/provider/auth_provider.dart';
import 'package:flutter_holistic_weather/screen/home_screen.dart';
import 'package:flutter_holistic_weather/screen/signup_screen.dart';
import 'package:flutter_holistic_weather/widget/custom_textform.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();
  GlobalKey<FormState> fromkey =   GlobalKey<FormState> ();
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providerobj=context.read<AuthProvider>();
    return Scaffold(
      appBar:  AppBar(
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
        title: Text("Login Page"),
      ),
       body: Form(
        key: fromkey,
        child: Column(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
          Icon(Icons.account_circle_outlined,size:60),
          SizedBox(height: 10,),
          CustomTextform(controller: email, label: "Email", prefixIcon: Icons.email),
           SizedBox(height: 10,),
           CustomTextform(controller: password, label: "Password", prefixIcon: Icons.lock,sufixIcon: Icons.visibility,obscure: true,),
            SizedBox(height: 20,),
            Center(
              child: ElevatedButton(onPressed: ()async{
                if(fromkey.currentState!.validate()){
                  final  succsess= await providerobj.loginpro(email: email.text, password: password.text);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(providerobj.auth?.message ?? ''),backgroundColor:  succsess? Colors.green:Colors.red,));
                  if(succsess){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> HomeScreen()));
                  }
                }
              }, child: Text("Login",style: TextStyle(fontWeight: .bold,color: Colors.white),),style: ElevatedButton.styleFrom(backgroundColor: Colors.orange,shape: RoundedRectangleBorder(borderRadius: .circular(30))),),
            ),
            SizedBox(height: 30,),
            Row(
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                Text("Don't have account ?",style: TextStyle(color: Colors.grey.shade400),),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context,MaterialPageRoute(builder: (context)=> SignupScreen()));
                  },
                  child: Text("Sign Up",style: TextStyle(fontWeight: .bold,color: Colors.red),),
                )
              ],
            )

          ],
        )),
    );
  }
}