import 'package:flutter/material.dart';
import 'package:med_time/color/color.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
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
                              color: Black.black,
                              height: 1,
                            ),
                          ),
                          Text(
                            "Take care of your health",
                            style: TextStyle(
                              color: Black.black,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
