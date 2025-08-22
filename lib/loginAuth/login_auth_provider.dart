import 'package:flutter/material.dart';
import 'package:provider_app/core/enum.dart';

class LoginAuthProvider with ChangeNotifier {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String defEmail = "riju";
  String defPassword = "123";

  StatusUtils status = StatusUtils.idle;

  void login() async {
    // async- function lai pailai inform gareko
    status = StatusUtils.loading;
    notifyListeners();
    await Future.delayed(Duration(seconds: 2));

    if (emailController.text == defEmail &&
        passwordController.text == defPassword) {
      status = StatusUtils.sucess;
    } else {
      status = StatusUtils.error;
    }
    notifyListeners();
  }

  void reset() {
    status = StatusUtils.idle;
    notifyListeners();
  }

  bool isVisible = false;

  void visible() {
    isVisible = !isVisible;
    notifyListeners();
  }
}
