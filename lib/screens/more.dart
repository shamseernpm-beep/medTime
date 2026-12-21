import 'package:flutter/material.dart';
import 'package:med_time/color/color.dart';
import 'package:med_time/routes/navigator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class More extends StatefulWidget {
  const More({super.key});

  @override
  State<More> createState() => _MoreState();
}

class _MoreState extends State<More> {
  void about() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("About MedTime"),
          content: Text(
            "MedTime is a Medicine Reminder Application.\n\n"
            "It helps you manage your daily medicines and "
            "track your medicine history.\n\n"
            "Your Medicine, Right on Time.",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Close"),
            ),
          ],
        );
      },
    );
  }

  void help() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Help"),
          content: Text(
            "1. Add your medicine.\n\n"
            "2. Enter medicine name and dosage.\n\n"
            "3. Select date and time.\n\n"
            "4. Check medicines on Home.\n\n"
            "5. View all medicines in Medicines.\n\n"
            "6. Check Taken and Missed history.",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Close"),
            ),
          ],
        );
      },
    );
  }

  void logout() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Logout"),
          content: Text("Are you sure you want to logout? "),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                final save = await SharedPreferences.getInstance();

                await save.setBool("isLogged", false);
                await save.remove("currentId");

                Navigator.pop(context);
                MovePage.gotoLogin(context);
              },
              child: Text("Logout", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 70),

              Image.asset(
                "assets/images/Logotext.png",
                height: 180,
                width: 310,
                fit: BoxFit.contain,
              ),

              SizedBox(height: 50),

              SizedBox(
                width: double.infinity,
                height: 65,
                child: ElevatedButton(
                  onPressed: () {
                    about();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.main,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, size: 25),
                      SizedBox(width: 15),
                      Text("About", style: TextStyle(fontSize: 17)),
                      Spacer(),
                      Icon(Icons.arrow_forward_ios, size: 16),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 65,
                child: ElevatedButton(
                  onPressed: () {
                    help();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.main,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.help_outline, size: 25),
                      SizedBox(width: 15),
                      Text("Help", style: TextStyle(fontSize: 17)),
                      Spacer(),
                      Icon(Icons.arrow_forward_ios, size: 16),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 65,
                child: ElevatedButton(
                  onPressed: () {
                    logout();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.logout, size: 25),
                      SizedBox(width: 15),
                      Text("Logout", style: TextStyle(fontSize: 17)),
                      Spacer(),
                      Icon(Icons.arrow_forward_ios, size: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
