import 'package:flutter/material.dart';
import 'package:med_time/color/color.dart';
import 'package:intl/intl.dart';
import 'package:med_time/routes/navigator.dart';
import 'package:med_time/widgets/date_card.dart';
import 'package:med_time/Widgets/medicine_card.dart';
import 'package:med_time/Widgets/elevatedbutton.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:med_time/model/user_model.dart';
import 'package:med_time/service/user_service.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String userName = "";
  final service = UserService();

  Future<void> getUserName() async {
    final save = await SharedPreferences.getInstance();

    String? userId = save.getString("currentUserId");

    if (userId == null) return;

    List<UserModel> users = service.getUser();

    UserModel? currentUser;

    for (var user in users) {
      if (user.id == userId) {
        currentUser = user;
        break;
      }
    }

    if (currentUser != null) {
      setState(() {
        userName = currentUser!.name;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getUserName();
  }

  String getTodayDate() {
    DateTime now = DateTime.now();

    return DateFormat('EEEE, MMMM d, y').format(now);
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
          child: Padding(
            padding: const EdgeInsets.only(left: 20, top: 40, right: 20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hello,$userName! ",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 30,
                                color: AppColors.black,
                                height: 1,
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              "Take care of your health",
                              style: TextStyle(
                                color: AppColors.black,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),

                      CircleAvatar(
                        radius: 35,
                        child: Icon(Icons.person, size: 35),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 25),
                DateCard(date: getTodayDate()),
                SizedBox(height: 25),
                Text(
                  "Upcoming Medicines",
                  style: TextStyle(
                    fontSize: 20,
                    color: AppColors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 15),

                MedicineCard(
                  medicineName: "Paracetamol",
                  dosage: "1 Tablet",
                  time: "02:30 PM",

                  onTaken: () {
                    MovePage.gotoHistory(context);
                  },
                  onSkipped: () {
                    MovePage.gotoHistory(context);
                  },
                  onPressed: () {
                    MovePage.gotoDetailspage(context);
                  },
                ),
                SizedBox(height: 20),
                CustomButton(
                  buttonText: "+ Add Medeicine",
                  onPressed: () {
                    MovePage.gotoAddpage(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
