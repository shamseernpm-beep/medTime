import 'dart:async';

import 'package:med_time/routes/navigator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:med_time/screens/login.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      check();
    });
  }

  Future<void> check() async {
    final save = await SharedPreferences.getInstance();

    bool isLogged = save.getBool("isLogged") ?? false;

    if (!mounted) return;

    if (isLogged) {
      MovePage.gotoNavigationBar(context);
    } else {
      MovePage.gotoLogin(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 30),
              Image.asset(
                'assets/images/Logotext.png',
                width: 450,
                height: 450,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 10),
              Image.asset(
                'assets/images/hurt.png',
                width: 200,
                height: 150,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
