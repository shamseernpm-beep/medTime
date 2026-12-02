import 'package:flutter/material.dart';
import 'package:med_time/color/color.dart';
import 'package:intl/intl.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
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
            padding: const EdgeInsets.only(left: 20, top: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello,Riswan!",
                            style: TextStyle(
                              fontSize: 30,
                              color: AppColors.black,
                              height: 1,
                            ),
                          ),
                          Text(
                            "Take care of your health",
                            style: TextStyle(
                              color: AppColors.black,
                              fontSize: 15,
                              height: 1,
                            ),
                          ),
                        ],
                      ),
                      CircleAvatar(
                        radius: 35,
                        child: Icon(Icons.person, size: 35),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 25),

                Center(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.grey,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.calendar_month, color: AppColors.main),
                        SizedBox(width: 12),
                        Text(
                          getTodayDate(),
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColors.main,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 35),
                Text(
                  "Upcoming Medicines",
                  style: TextStyle(fontSize: 20, color: AppColors.black),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
