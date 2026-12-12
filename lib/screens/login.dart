import 'package:flutter/material.dart';
import 'package:med_time/color/color.dart';
import 'package:med_time/model/user_model.dart';
import 'package:med_time/routes/navigator.dart';
import 'package:med_time/Widgets/elevatedbutton.dart';
import 'package:med_time/service/user_service.dart';
import 'package:med_time/Widgets/custom_textform.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final service = UserService();

  final emailControlle = TextEditingController();
  final passwordController = TextEditingController();

  final newPass = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailControlle.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    String email = emailControlle.text;
    String password = passwordController.text;

    List<UserModel> users = service.getUser();
    UserModel? currenrUser;

    for (var user in users) {
      if (user.email.toLowerCase() == email.toLowerCase() &&
          user.password == password) {
        currenrUser = user;
        break;
      }
    }

    if (currenrUser != null) {
      final save = await SharedPreferences.getInstance();

      await save.setBool("isLogged", true);
      await save.setString("currentUserId", currenrUser.id);

      MovePage.gotoNavigationBar(context);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Invalid email or Password")));
    }
  }

  void forgotPassword() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Forgot Password"),
          content: TextFormField(
            controller: emailControlle,
            decoration: InputDecoration(
              hintText: "Enter your registered email",
              prefixIcon: Icon(Icons.email),
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                checkEmail();
              },
              child: Text("Reset Password"),
            ),
          ],
        );
      },
    );
  }

  Future<void> checkEmail() async {
    String email = emailControlle.text;

    List<UserModel> users = service.getUser();

    UserModel? matchedUser;

    for (var user in users) {
      if (user.email.toLowerCase() == email.toLowerCase()) {
        matchedUser = user;
        break;
      }
    }

    if (matchedUser != null) {
      Navigator.pop(context);
      newPassword();
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Email not matched")));
    }
  }

  void newPassword() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Create New Password"),
          content: TextFormField(
            controller: newPass,
            decoration: InputDecoration(
              hintText: "Enter new password",
              prefixIcon: Icon(Icons.lock),
              border: OutlineInputBorder(),
            ),
            obscureText: true,
          ),
          actions: [
            TextButton(
              onPressed: () {
                saveNewPass();
              },
              child: Text("Save Password"),
            ),
          ],
        );
      },
    );
  }

  Future<void> saveNewPass() async {
    String email = emailControlle.text;

    List<UserModel> users = service.getUser();

    for (var user in users) {
      if (user.email.toLowerCase() == email.toLowerCase()) {
        user.password = newPass.text;

        await user.save();
      }
    }

    Navigator.pop(context);

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Password changed successfully")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Center(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  SizedBox(height: 70),
                  Image.asset(
                    'assets/images/medicine.png',
                    width: 150,
                    height: 150,
                  ),
                  SizedBox(height: 10),

                  Text(
                    "Welcome Back!",
                    style: TextStyle(
                      fontSize: 35,
                      color: AppColors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  Text(
                    "Sign in to continue",
                    style: TextStyle(color: AppColors.black, fontSize: 20),
                  ),

                  SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    child: CustomTextForm(
                      controller: emailControlle,
                      hintText: "Enter your email",
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your email";
                        }
                        if (!value.contains('@')) {
                          return "Enter a valid email";
                        }
                        return null;
                      },
                    ),
                  ),

                  SizedBox(height: 10),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    child: CustomTextForm(
                      controller: passwordController,
                      hintText: "Enter your password",
                      prefixIcon: Icons.lock_outline,
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your Password";
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: 30),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    child: CustomButton(
                      buttonText: "Login",
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          login();
                        }
                      },
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: TextButton(
                      onPressed: () {
                        forgotPassword();
                      },
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(
                          color: Color(0xFF258F78),
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          decorationColor: Color(0xFF258F78),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 5,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Divider(color: Colors.grey, thickness: 1),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: Text(
                            "OR",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(color: Colors.grey, thickness: 1),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.only(top: 10, bottom: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: TextStyle(
                            fontSize: 15,
                            color: AppColors.black,
                          ),
                        ),

                        TextButton(
                          onPressed: () {
                            MovePage.gotoSignup(context);
                          },
                          child: Text(
                            "Sign Up",
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF258F78),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
