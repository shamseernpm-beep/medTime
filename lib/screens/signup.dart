import 'package:flutter/material.dart';
import 'package:med_time/color/color.dart';
import 'package:med_time/model/user_model.dart';
import 'package:med_time/routes/navigator.dart';
import 'package:med_time/Widgets/elevatedbutton.dart';
import 'package:med_time/Widgets/custom_textform.dart';
import 'package:med_time/service/user_service.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final service = UserService();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> save() async {
    String email = emailController.text;

    bool exists = service.isEmailExists(email);

    if (exists) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("This email is already ergistered")),
      );
      return;
    }

    UserModel newUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: nameController.text,
      email: emailController.text,
      password: passwordController.text,
    );

    await service.adduser(newUser);

    MovePage.gotoLogin(context);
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
            child: Column(
              children: [
                SizedBox(height: 40),

                Image.asset(
                  'assets/images/medicine.png',
                  width: 150,
                  height: 150,
                ),

                Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 30,
                    color: AppColors.black,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                Text("Join medTime today", style: TextStyle(fontSize: 17)),
                SizedBox(height: 30),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Form(
                    key: formKey,
                    child: Column(
                      children: [
                        CustomTextForm(
                          controller: nameController,
                          hintText: "Full Name",
                          prefixIcon: Icons.person_outline,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your full name";
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: 15),

                        CustomTextForm(
                          controller: emailController,
                          hintText: "Email Address",
                          prefixIcon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your email";
                            }

                            if (!value.contains('@') || !value.contains('.')) {
                              return "Please enter a valid email";
                            }

                            return null;
                          },
                        ),

                        SizedBox(height: 15),

                        CustomTextForm(
                          controller: passwordController,
                          hintText: "Password",
                          prefixIcon: Icons.lock_outline,
                          obscureText: !isPasswordVisible,
                          suffixIcon: IconButton(
                            icon: Icon(
                              isPasswordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () {
                              setState(() {
                                isPasswordVisible = !isPasswordVisible;
                              });
                            },
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your password";
                            }

                            if (value.length < 4) {
                              return "Password must contain at least 4 characters";
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 15),

                        CustomTextForm(
                          controller: confirmPasswordController,
                          hintText: "Confirm Password",
                          prefixIcon: Icons.lock_outline,
                          obscureText: !isConfirmPasswordVisible,
                          suffixIcon: IconButton(
                            icon: Icon(
                              isConfirmPasswordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () {
                              setState(() {
                                isConfirmPasswordVisible =
                                    !isConfirmPasswordVisible;
                              });
                            },
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please confirm your password";
                            }

                            if (value != passwordController.text) {
                              return "Passwords do not match";
                            }

                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: CustomButton(
                    buttonText: "Create Account",
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        await save();
                      }
                    },
                  ),
                ),
                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: TextStyle(fontSize: 15, color: AppColors.black),
                    ),
                    TextButton(
                      onPressed: () {
                        MovePage.gotoLogin(context);
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF258F78),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
