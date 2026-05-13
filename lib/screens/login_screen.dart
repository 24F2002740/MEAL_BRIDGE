import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../widgets/bottom_nav.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  bool isPasswordHidden = true;
  bool isLoading = false;

  Future<void> handleLogin() async {

    String email =
        emailController.text.trim();

    String password =
        passwordController.text.trim();

    // VALIDATION

    if (email.isEmpty || !email.contains('@')) {

      showMessage("Enter valid email");
      return;
    }

    if (password.isEmpty || password.length < 6) {

      showMessage(
        "Password must be at least 6 characters",
      );

      return;
    }

    try {

      setState(() {
        isLoading = true;
      });

      // FIREBASE LOGIN

      await FirebaseAuth.instance
          .signInWithEmailAndPassword(

        email: email,
        password: password,
      );

      setState(() {
        isLoading = false;
      });

      showMessage("Login Successful 🎉");

      // OPEN MAIN APP

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(
          builder: (_) => BottomNav(),
        ),
      );

    } on FirebaseAuthException catch (e) {

      setState(() {
        isLoading = false;
      });

      showMessage(
        e.message ?? "Login Failed ❌",
      );

    } catch (e) {

      setState(() {
        isLoading = false;
      });

      showMessage(
        "Something went wrong ❌",
      );
    }
  }

  // BEAUTIFUL POPUP MESSAGE

  void showMessage(String msg) {

    bool isSuccess =
        msg.toLowerCase().contains("successful");

    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(

        backgroundColor:
            isSuccess ? Colors.green : Colors.red,

        behavior: SnackBarBehavior.floating,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),

        margin: const EdgeInsets.all(15),

        content: Row(

          children: [

            Icon(
              isSuccess
                  ? Icons.check_circle
                  : Icons.error,
              color: Colors.white,
            ),

            const SizedBox(width: 12),

            Expanded(

              child: Text(

                msg,

                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),

        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.green,

      body: SafeArea(

        child: Column(

          children: [

            // TOP GREEN SECTION

            Container(

              padding: const EdgeInsets.all(20),

              decoration: const BoxDecoration(

                gradient: LinearGradient(

                  colors: [
                    Color(0xFF2E7D32),
                    Color(0xFF43A047),
                  ],
                ),
              ),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const SizedBox(height: 10),

                  Container(

                    padding:
                        const EdgeInsets.all(14),

                    decoration: BoxDecoration(

                      color: Colors.orange,

                      borderRadius:
                          BorderRadius.circular(18),
                    ),

                    child: const Icon(

                      Icons.restaurant,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(

                    "Welcome back! 👋",

                    style: TextStyle(

                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(

                    "Log in to continue making an impact",

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),

            // WHITE SECTION

            Expanded(

              child: Container(

                padding:
                    const EdgeInsets.all(20),

                decoration: const BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.vertical(

                    top: Radius.circular(30),
                  ),
                ),

                child: Column(

                  children: [

                    const SizedBox(height: 10),

                    // EMAIL

                    TextField(

                      controller:
                          emailController,

                      decoration: InputDecoration(

                        prefixIcon:
                            const Icon(Icons.email),

                        hintText:
                            "Enter your email",

                        filled: true,

                        fillColor:
                            Colors.green.shade50,

                        border:
                            OutlineInputBorder(

                          borderRadius:
                              BorderRadius.circular(14),

                          borderSide:
                              BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // PASSWORD

                    TextField(

                      controller:
                          passwordController,

                      obscureText:
                          isPasswordHidden,

                      decoration: InputDecoration(

                        prefixIcon:
                            const Icon(Icons.lock),

                        hintText:
                            "Password",

                        filled: true,

                        fillColor:
                            Colors.green.shade50,

                        border:
                            OutlineInputBorder(

                          borderRadius:
                              BorderRadius.circular(14),

                          borderSide:
                              BorderSide.none,
                        ),

                        suffixIcon: IconButton(

                          icon: Icon(

                            isPasswordHidden
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),

                          onPressed: () {

                            setState(() {

                              isPasswordHidden =
                                  !isPasswordHidden;
                            });
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Align(

                      alignment:
                          Alignment.centerRight,

                      child: Text(

                        "Forgot Password?",

                        style: TextStyle(
                          color:
                              Colors.orange.shade700,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // LOGIN BUTTON

                    GestureDetector(

                      onTap:
                          isLoading ? null : handleLogin,

                      child: Container(

                        width: double.infinity,

                        padding:
                            const EdgeInsets.symmetric(
                          vertical: 16,
                        ),

                        decoration: BoxDecoration(

                          gradient:
                              const LinearGradient(

                            colors: [
                              Color(0xFF2E7D32),
                              Color(0xFF1B5E20),
                            ],
                          ),

                          borderRadius:
                              BorderRadius.circular(16),
                        ),

                        child: Center(

                          child: isLoading

                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )

                              : const Text(

                                  "Log In →",

                                  style: TextStyle(

                                    color: Colors.white,

                                    fontWeight:
                                        FontWeight.bold,

                                    fontSize: 18,
                                  ),
                                ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "or continue with",
                    ),

                    const SizedBox(height: 15),

                    Row(

                      children: [

                        Expanded(
                          child:
                              socialButton("🍎 Apple"),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child:
                              socialButton("G Google"),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // CREATE ACCOUNT

                    GestureDetector(

                      onTap: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (_) =>
                                const SignupScreen(),
                          ),
                        );
                      },

                      child: const Text(

                        "New here? Create account",

                        style: TextStyle(

                          color: Colors.orange,

                          fontWeight: FontWeight.bold,

                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget socialButton(String text) {

    return Container(

      padding:
          const EdgeInsets.symmetric(
        vertical: 12,
      ),

      decoration: BoxDecoration(

        color: Colors.green.shade50,

        borderRadius:
            BorderRadius.circular(14),
      ),

      child: Center(

        child: Text(

          text,

          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}