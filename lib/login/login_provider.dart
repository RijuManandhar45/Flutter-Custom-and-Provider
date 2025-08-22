import 'package:flutter/material.dart';
import 'package:provider_app/core/enum.dart';
import 'package:provider_app/login/signup_page.dart';

class LoginProvider with ChangeNotifier {
  final TextEditingController emailController = TextEditingController();
  final String? defEmail = "riju";
  final TextEditingController passwordController = TextEditingController();
  final String? defPassword = "123";

  StatusUtils status = StatusUtils.idle;

  void login() async {
    status = StatusUtils.loading;
    notifyListeners();

    await Future.delayed(Duration(seconds: 2));

    if (emailController.text == defEmail &&
        passwordController.text == defPassword) {
      status = StatusUtils.sucess;
      notifyListeners();
    } else {
      status = StatusUtils.error;
    }
    notifyListeners();
  }

  void reset() {
    status = StatusUtils.idle;
  }
}
