import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_app/core/enum.dart';
import 'package:provider_app/login/signup_page.dart';
import 'package:provider_app/loginAuth/login_auth_provider.dart';

class LoginAuthPage extends StatelessWidget {
  const LoginAuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: SafeArea(
          child: Consumer<LoginAuthProvider>(
            builder: (_, provider, child) {
              if (provider.status == StatusUtils.loading) {
                return Center(child: CircularProgressIndicator());
              }
              if (provider.status == StatusUtils.sucess) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("✅Login Sucessful"),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: const Color.fromARGB(255, 74, 135, 76),
                    ),
                  );
                  Navigator.push(
                      context, MaterialPageRoute(builder: (_) => SignupPage()));
                  provider.reset();
                });
              }
              if (provider.status == StatusUtils.error) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text("❌Invalid Email or Password"),
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: const Color.fromARGB(255, 155, 72, 66),
                  ));
                  provider.reset();
                });
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Login to your account",
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.w600),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Email",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                  ),
                  CustomTextFormField(
                    hintText: "Enter your email",
                    hintStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.email_outlined),
                    controller: provider.emailController,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Password",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                  ),
                  CustomTextFormField(
                    hintText: "Enter your password",
                    hintStyle: TextStyle(color: Colors.grey),
                    suffixIcon: IconButton(
                        onPressed: () {
                          provider.visible();
                        },
                        icon: Icon(provider.isVisible
                            ? Icons.visibility
                            : Icons.visibility_off)),
                    controller: provider.passwordController,
                    obscureText: provider.isVisible ? false : true,
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                          onPressed: () {
                            provider.login();
                          },
                          child: Text("Login")),
                    ],
                  )
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class CustomTextFormField extends StatelessWidget {
  String? hintText;
  Widget? prefixIcon;
  Widget? suffixIcon;
  TextStyle? hintStyle;
  TextEditingController? controller;
  bool obscureText;
  CustomTextFormField({
    super.key,
    this.hintText,
    this.hintStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.controller,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
          border: OutlineInputBorder(),
          hintText: hintText,
          hintStyle: hintStyle,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon),
      controller: controller,
      obscureText: obscureText,
    );
  }
}
