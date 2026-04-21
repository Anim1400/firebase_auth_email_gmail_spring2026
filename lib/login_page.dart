import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final AuthService authService = AuthService();

  bool isLoading = false;
  bool isHidden = true;
  String message = '';

  void showMessage(String msg) {
    setState(() {
      message = msg;
    });
  }

  void login() async {
    setState(() {
      isLoading = true;
      message = '';
    });

    try {
      final user = await authService.signInEmail(
        emailController.text,
        passwordController.text,
      );

      if (user != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomePage()),
        );
      } else {
        showMessage("Invalid Email or Password");
      }
    } catch (e) {
      showMessage("Login failed: ${e.toString()}");
    } finally {
      setState(() => isLoading = false);
    }
  }

  void register() async {
    setState(() {
      isLoading = true;
      message = '';
    });

    try {
      final user = await authService.registerEmail(
        emailController.text,
        passwordController.text,
      );

      if (user != null) {
        showMessage("Registration Successful!");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomePage()),
        );
      }
    } catch (e) {
      showMessage("Registration failed: ${e.toString()}");
    } finally {
      setState(() => isLoading = false);
    }
  }

  void googleLogin() async {
    setState(() {
      isLoading = true;
      message = '';
    });

    try {
      final user = await authService.signInWithGoogle();

      if (user != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomePage()),
        );
      } else {
        showMessage("Google Sign-In failed");
      }
    } catch (e) {
      showMessage("Google Sign-In error: ${e.toString()}");
    } finally {
      setState(() => isLoading = false);
    }
  }

  InputDecoration inputStyle(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.white70),
      hintStyle: TextStyle(color: Colors.white54),
      filled: true,
      fillColor: Colors.white.withOpacity(0.1),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blueAccent, Colors.cyan],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Glass Card
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white24),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.flutter_dash,
                        size: 70, color: Colors.white),

                    SizedBox(height: 12),

                    Text(
                      "Sign In",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 20),

                    if (message.isNotEmpty)
                      Container(
                        padding: EdgeInsets.all(10),
                        margin: EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          message,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),

                    // Email
                    TextField(
                      controller: emailController,
                      style: TextStyle(color: Colors.white),
                      decoration: inputStyle("Email", Icons.email),
                    ),

                    SizedBox(height: 16),

                    // Password
                    TextField(
                      controller: passwordController,
                      obscureText: isHidden,
                      style: TextStyle(color: Colors.white),
                      decoration: inputStyle("Password", Icons.lock).copyWith(
                        suffixIcon: IconButton(
                          icon: Icon(
                            isHidden
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.white70,
                          ),
                          onPressed: () {
                            setState(() => isHidden = !isHidden);
                          },
                        ),
                      ),
                    ),

                    SizedBox(height: 24),

                    // Login Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : login,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: isLoading
                            ? CircularProgressIndicator()
                            : Text(
                          "LOGIN",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 10),

                    // Register
                    TextButton(
                      onPressed: isLoading ? null : register,
                      child: Text(
                        "Create Account",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),

                    SizedBox(height: 16),

                    Text("OR", style: TextStyle(color: Colors.white70)),

                    SizedBox(height: 16),

                    // Google Button
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: isLoading ? null : googleLogin,
                        icon: Icon(Icons.login, color: Colors.white),
                        label: Text(
                          "Continue with Google",
                          style: TextStyle(color: Colors.white),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          side: BorderSide(color: Colors.white30),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}