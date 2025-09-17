import 'package:flutter/material.dart';
import 'package:hands_on_flutter/features/auth/models/auth_response.dart';
import 'package:hands_on_flutter/features/auth/repositories/auth_repository.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late bool isLoading;
  @override
  void initState() {
    super.initState();
    isLoading = false;
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    AuthRepository authRepository = AuthRepositoryImpl();
    late AuthResponse response;
    return Scaffold(
      appBar: AppBar(title: const Text("Login Screen")),
      body: Center(
        // - Handle any loading states in the UI.
        child: isLoading
            ? const CircularProgressIndicator()
            : Column(
                children: [
                  TextField(
                    controller: emailController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'email',
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: passwordController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'password',
                    ),
                  ),
                  const SizedBox(height: 8),
                  // - Add a login button.
                  OutlinedButton(
                    // - The login button callback needs to:
                    //   - Verify the entered email follows the format of an email.
                    //   - Verify the password is **at least 8 characters long**, uses **numbers and letters**, and has **at least one** of the following special characters: **!, @, #, $, %, &**.
                    //   - Call your `AuthRepository` implementation, sending the email and password entered.
                    onPressed: () async {
                      !verifyEmail(emailController.text)
                          // - Show a Snackbar for any errors received.
                          ? ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Invalid format')),
                            )
                          : !verifyPassword(passwordController.text)
                              ? ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text(
                                          'Passwords must contain 1 letter, number, a special character, and be at least 8 characters long.')),
                                )
                              : setState(() {
                                  isLoading = true;
                                });
                      if (isLoading) {
                        response = await authRepository.login(
                          email: emailController.text,
                          password: passwordController.text,
                        );
                      }
                      setState(() {
                        isLoading = false;
                      });
                      if (context.mounted) {
                        // - Navigate to the named route '/home' upon successful login.
                        verifyLogin(response)
                            ? Navigator.pushNamed(context, '/home')
                            : ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content:
                                        Text('Invalid Username or Password.')),
                              );
                      } else {
                        return;
                      }
                    },
                    child: const Text('login'),
                  )
                ],
              ),
      ),
    );
  }

  bool verifyEmail(String email) {
    return email.contains('@') && email.contains('.com');
  }

  bool verifyPassword(String password) {
    if (password.length < 8) {
      return false;
    } else {
      final regex = RegExp('^(?=.*[a-zA-Z])(?=.*[0-9])(?=.*[!@#\$%&]).+\$');
      return regex.hasMatch(password);
    }
  }

  bool verifyLogin(AuthResponse response) {
    return response.statusCode == 200;
  }
}
