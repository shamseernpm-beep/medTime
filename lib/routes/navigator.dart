import 'package:flutter/material.dart';
import 'package:med_time/screens/addmedicine.dart';
import 'package:med_time/screens/bottom_navigation.dart';
import 'package:med_time/screens/details.dart';
import 'package:med_time/screens/history.dart';
import 'package:med_time/screens/home.dart';
import 'package:med_time/screens/login.dart';
import 'package:med_time/screens/signup.dart';
import 'package:med_time/model/medicine_model.dart';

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

  static Future<void> gotoAddpage(
    BuildContext context, {
    MedicineModel? medicine,
  }) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Add(medicine: medicine)),
    );
  }

  static Future<void> gotoDetailspage(
    BuildContext context, {
    required MedicineModel medicine,
  }) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Details(medicine: medicine)),
    );
  }

  static void gotoNavigationBar(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => BottomNavigation()),
    );
  }

  static void gotoHistory(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => History()));
  }
}
