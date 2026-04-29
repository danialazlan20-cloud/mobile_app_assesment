import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:jm26_4a/signin.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: SignUpPage(),
//     );
//   }
// }

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {

  // Variable Declaration
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  final auth = FirebaseAuth.instance;

  // Condition to check textfield input ada ke tidak

  Future<void> signup() async {
    try {
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      print("Firebase user UID: ${userCredential.user?.uid}");

    } on FirebaseAuthException catch (e) {
      print("Firebase error code: ${e.code}");
      print("Firebase message: ${e.message}");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Signup failed")),
      );
    } catch (e) {
      print("General error: $e");
    }
  }


  // Future<void> signup() async {
  //
  //   String email = emailController.text.trim();
  //   String password = passwordController.text.trim();
  //
  //   if(email.isEmpty || password.isEmpty){
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('Email and Password Cannot be empty !'))
  //     );
  //     return;
  //   }
  //
  // // send register in firebase Authentication
  //
  //   try{
  //     final userCredential = await auth.createUserWithEmailAndPassword(
  //         email: emailController.text,
  //         password: passwordController.text
  //     );
  //
  //     final user = userCredential.user;
  //
  //   // IF fail
  //     if(user == null){
  //       throw Exception('Registration Failed!');
  //     }
  //
  //     // if success
  //     Navigator.push(context, MaterialPageRoute(builder: (context) => SignInPage()));
  //
  //   }catch (e) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text(e.toString())),
  //     );
  //   }
  //
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [

                const Text(
                  "Create Account",
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 25),

                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Full Name",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: confirmController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Confirm Password",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: signup,
                    child: const Text("Sign Up"),
                  ),
                ),


              ],
            ),
          ),
        ),
      ),
    );
  }
}