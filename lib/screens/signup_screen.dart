import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/auth_service.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final email = TextEditingController();
  final password = TextEditingController();

  String role = "student";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Signup")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: email,
              decoration: InputDecoration(labelText: "Email"),
            ),

            TextField(
              controller: password,
              decoration: InputDecoration(labelText: "Password"),
              obscureText: true,
            ),

            SizedBox(height: 10),

            DropdownButton<String>(
              value: role,
              items: [
                DropdownMenuItem(value: "student", child: Text("Student")),
                DropdownMenuItem(value: "supervisor", child: Text("Supervisor")),
              ],
              onChanged: (value) {
                setState(() {
                  role = value!;
                });
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                try {
                  UserCredential userCredential =
                      await AuthService().signUp(
                    email.text,
                    password.text,
                  );

                  String uid = userCredential.user!.uid;

                  await FirebaseFirestore.instance
                      .collection("users")
                      .doc(uid)
                      .set({
                    "email": email.text,
                    "role": role,
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Signup Successful")),
                  );

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => LoginScreen()),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Error: $e")),
                  );
                }
              },
              child: Text("Signup"),
            ),
          ],
        ),
      ),
    );
  }
}