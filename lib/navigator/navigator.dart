import 'package:flutter/material.dart';
import 'package:med_time/view/signup.dart';

class MovePage {
  static void gotoSignup(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => Signup()));
  }
}
