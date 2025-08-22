import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_app/login/login_provider.dart';
import 'package:provider_app/widget/custom_text_form_field.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SafeArea(
            child: Consumer<LoginProvider>(
              builder: (_, provider, child) {
                return Column(
                  children: [
                    Form(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Text(
                              "Sign in to create an account",
                              style: TextStyle(
                                  fontSize: 30, fontWeight: FontWeight.w600),
                            ),
                          ),
                          SizedBox(
                            height: 16,
                          ),
                          Text(
                            "Email",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w600),
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          CustomTextFormField(
                            hintText: "Enter your Email",
                            prefixIcon: Icon(Icons.email_outlined),
                            controller: provider.emailController,
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Text(
                            "Password",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w600),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: CustomTextFormField(
                              hintText: "Enter your Password",
                              suffixIcon: Icon(Icons.visibility),
                              controller: provider.passwordController,
                            ),
                          ),
                          Center(
                            child: ElevatedButton(
                                onPressed: () {}, child: Text("Sign In")),
                          )
                        ],
                      ),
                    )
                  ],
                );
              },
            ),
          )),
    );
  }
}
