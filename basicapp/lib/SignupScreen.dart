import 'package:basicapp/HomeScreen.dart';
import 'package:basicapp/LoginScreen.dart';
import 'package:basicapp/MyTextFormField.dart';
import 'package:basicapp/validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool isPass = true;
  final formkey = GlobalKey<FormState>();
  TextEditingController passwordInput = TextEditingController();
  TextEditingController emailInput = TextEditingController();

  void isPassFunc() {
    setState(() {
      isPass = !isPass;
    });
  }

  void signup() async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailInput.text,
            password: passwordInput.text,
          );
      print(credential);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.greenAccent,
            content: Text("The password provided is too weak."),
          ),
        );
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.redAccent,
            content: Text("The account already exists for that email."),
          ),
        );
      }
    } catch (e) {
      print(e);
    }
  }

  Future<UserCredential> signInWithGoogle() async {
    // Create a new provider
    GoogleAuthProvider googleProvider = GoogleAuthProvider();

    googleProvider.addScope(
      'https://www.googleapis.com/auth/contacts.readonly',
    );
    googleProvider.setCustomParameters({'login_hint': 'user@example.com'});

    // Once signed in, return the UserCredential
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen()),
    );
    return await FirebaseAuth.instance.signInWithPopup(googleProvider);

    // Or use signInWithRedirect
    // return await FirebaseAuth.instance.signInWithRedirect(googleProvider);
  }

  @override
  Widget build(BuildContext context) {
    print(isPass);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Text(
                  "Signup Screen",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight(600)),
                ),
              ),
            ),

            SizedBox(height: 100),
            Form(
              key: formkey,
              child: Column(
                children: [
                  MyTextFormField(
                    controller: emailInput,
                    hintText: "Enter your email",
                    validationFunction: emailValidator,
                  ),
                  MyTextFormField(
                    isPasswordField: isPass,
                    controller: passwordInput,
                    hintText: "Enter your password",
                    // validationFunction: passwordValidator,
                  ),
                  IconButton(
                    onPressed: isPassFunc,
                    icon: Icon(Icons.remove_red_eye),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 32, 32, 32),
                      foregroundColor: Colors.white,
                    ),

                    onPressed: () {
                      if (formkey.currentState?.validate() ?? false) {
                        signup();
                      }
                      return;
                    },
                    child: Text("Signup"),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have an account? "),
                      GestureDetector(
                        child: Text("Login"),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  IconButton(
                    onPressed: signInWithGoogle,
                    icon: Icon(Icons.g_mobiledata),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
