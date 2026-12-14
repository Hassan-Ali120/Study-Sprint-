import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:newsprint/screens/forgot_password.dart';
import 'package:newsprint/screens/register.dart';
import 'package:newsprint/pages/home.dart';


class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}


class _SignInScreenState extends State<SignInScreen> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool loading = false;


  Future<void> loginUser() async {

    try {

      setState(() {
        loading = true;
      });


      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (!mounted) return;

      // Login successful
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
      );


    } on FirebaseAuthException catch(e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message ?? "Login failed"),
        ),
      );


    } finally {

      if (mounted) {
        setState(() {
          loading = false;
        });
      }

    }

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFF7F7FC),

      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(24),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [


              const SizedBox(height:20),


              const Text(
                "Welcome back",
                style: TextStyle(
                  fontSize:28,
                  fontWeight:FontWeight.bold,
                  color:Color(0xFF5E56C2),
                ),
              ),


              const SizedBox(height:8),


              const Text(
                "👋 Sign in to continue studying",
                style:TextStyle(
                  color:Color(0xFF757295),
                ),
              ),



              const SizedBox(height:30),



              const Text(
                "Email address",
                style:TextStyle(
                  fontWeight:FontWeight.bold,
                ),
              ),


              const SizedBox(height:8),



              TextField(

                controller: emailController,

                decoration: InputDecoration(

                  hintText:"ali@email.com",

                  filled:true,

                  fillColor:Colors.white,

                  suffixIcon:const Icon(Icons.email_outlined),

                  border:OutlineInputBorder(

                    borderRadius:BorderRadius.circular(12),

                  ),

                ),

              ),



              const SizedBox(height:20),



              const Text(
                "Password",
                style:TextStyle(
                  fontWeight:FontWeight.bold,
                ),
              ),



              const SizedBox(height:8),



              TextField(

                controller:passwordController,

                obscureText:true,


                decoration:InputDecoration(

                  hintText:"••••••••",

                  filled:true,

                  fillColor:Colors.white,

                  suffixIcon:const Icon(Icons.visibility_outlined),


                  border:OutlineInputBorder(

                    borderRadius:BorderRadius.circular(12),

                  ),

                ),

              ),



              const SizedBox(height:15),



              Align(

                alignment:Alignment.centerRight,

                child:GestureDetector(

                  onTap:(){

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:(context)=>const ForgotPasswordScreen(),

                      ),

                    );

                  },

                  child:const Text(

                    "Forgot password?",

                    style:TextStyle(

                      color:Color(0xFF5E56C2),

                      fontWeight:FontWeight.bold,

                    ),

                  ),

                ),

              ),



              const SizedBox(height:30),



              ElevatedButton(

                onPressed: loading ? null : loginUser,


                style:ElevatedButton.styleFrom(

                  backgroundColor:const Color(0xFF5E56C2),

                  padding:const EdgeInsets.symmetric(vertical:16),

                  shape:RoundedRectangleBorder(

                    borderRadius:BorderRadius.circular(12),

                  ),

                ),


                child: loading

                ?

                const CircularProgressIndicator(
                  color:Colors.white,
                )


                :

                const Text(

                  "Sign in",

                  style:TextStyle(

                    color:Colors.white,

                    fontSize:18,

                    fontWeight:FontWeight.bold,

                  ),

                ),

              ),




              const SizedBox(height:30),



              Row(

                mainAxisAlignment:MainAxisAlignment.center,

                children:[


                  const Text(
                    "No account? ",
                  ),


                  GestureDetector(

                    onTap:(){

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder:(context)=>const RegisterScreen(),

                        ),

                      );

                    },


                    child:const Text(

                      "Create one",

                      style:TextStyle(

                        color:Color(0xFF5E56C2),

                        fontWeight:FontWeight.bold,

                      ),

                    ),

                  )

                ],

              )


            ],

          ),

        ),

      ),

    );

  }



  @override
  void dispose(){

    emailController.dispose();

    passwordController.dispose();

    super.dispose();

  }

}