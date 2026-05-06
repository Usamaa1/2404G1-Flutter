import 'package:basicapp/HomeScreen.dart';
import 'package:basicapp/MyTextField.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  TextEditingController emailAddress = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Text(
                  "Login Screen",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight(600)),
                ),
              ),
            ),

            SizedBox(height: 100),

            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: TextField(
            //     decoration: InputDecoration(
            //       hintText: "Enter your email",
            //       // helperText: "jfksdjfksdjkfds"
            //       // labelText: "jfasdkjfksdjf"
            //       // errorText: "jfdsakjfkdsjfkjsd"
            //       border: OutlineInputBorder(
            //         borderRadius: BorderRadius.circular(10)
            //       )

            //     ),
            //   ),
            // ),
            MyTextField(hintText: "Enter your email", controller: emailAddress),
            MyTextField(
              hintText: "Enter your password",
              isPasswordField: true,
              controller: password,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 32, 32, 32),
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                try {
                  print(emailAddress.text);
                  print(password.text);
                  final credential = await FirebaseAuth.instance
                      .signInWithEmailAndPassword(
                        email: emailAddress.text,
                        password: password.text,
                      );
                  print(credential);

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                } on FirebaseAuthException catch (e) {
                  if (e.code == 'invalid-credential') {
                    print('No user found for that email.');
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.redAccent,
                        content: Text("Invalid Credentials"),
                      ),
                    );
                  }
                }
              },
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
