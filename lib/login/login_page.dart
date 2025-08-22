import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_app/core/enum.dart';
import 'package:provider_app/login/login_provider.dart';
import 'package:provider_app/login/signup_page.dart';
import 'package:provider_app/widget/custom_text_form_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SafeArea(
          child: Consumer<LoginProvider>(builder: (_, provider, child) {
            if (provider.status == StatusUtils.loading) {
              return CircularProgressIndicator();
            }
            return Column(
              children: [
                Form(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          "Login to your account",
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
                            onPressed: () {
                              provider.login();
                              print(provider.status);
                              if (provider.status == StatusUtils.sucess) {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => SignupPage()));
                              }
                            },
                            child: Text("Login")),
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                        Text(
                          "Don't have an account?",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => SignupPage()));
                          },
                          child: Text(
                            "Sign In",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        )
                      ]),
                    ],
                  ),
                )
              ],
            );
          }),
        ),
      ),
    );
  }
}
