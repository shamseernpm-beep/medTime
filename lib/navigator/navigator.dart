import 'package:flutter/material.dart';
import 'package:med_time/view/addmedicine.dart';
import 'package:med_time/view/bottom_navigation.dart';
import 'package:med_time/view/details.dart';
import 'package:med_time/view/home.dart';
import 'package:med_time/view/login.dart';
import 'package:med_time/view/signup.dart';

class MovePage {
  static void gotoSignup(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => Signup()));
  }

  static void gotoLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Login()),
    );
  }

  static void gotoHome(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Home()),
    );
  }

  static void gotoAddpage(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => Add()));
  }

  static void gotoDetailspage(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => Details()));
  }

  static void gotoNavigationBar(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => BottomNavigation()),
    );
  }
}
