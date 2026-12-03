import 'package:flutter/material.dart';
import 'package:med_time/color/color.dart';
import 'package:med_time/navigator/navigator.dart';

class Details extends StatefulWidget {
  const Details({super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  Future<void> click() async {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text("Delete Medicine?"),
          content: Text("Are you sure you want to delete this medicine?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                // Add delete functionality here
              },
              child: Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/background.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back Button
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_ios),
                ),

                SizedBox(height: 25),

                // Medicine Image
                Center(
                  child: CircleAvatar(
                    radius: screenWidth * 0.16,
                    backgroundColor: AppColors.main,
                    child: Image.asset(
                      'assets/images/medicinelogo.png',
                      width: screenWidth * 0.24,
                      height: screenWidth * 0.24,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                SizedBox(height: 25),

                // Medicine Name
                Center(
                  child: Text(
                    "Paracetamol",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                ),

                SizedBox(height: 5),

                // Dosage
                Center(
                  child: Text(
                    "1 Tab",
                    style: TextStyle(
                      fontSize: 19,
                      color: AppColors.main,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                SizedBox(height: 35),

                // Date and Time Card
                Center(
                  child: Container(
                    width: double.infinity,
                    constraints: BoxConstraints(maxWidth: 320),
                    padding: EdgeInsets.symmetric(horizontal: 22, vertical: 22),
                    decoration: BoxDecoration(
                      color: AppColors.grey,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.main, width: 1),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_month_outlined,
                              color: AppColors.main,
                              size: 24,
                            ),
                            SizedBox(width: 15),
                            Text(
                              "Nov 23, 2026",
                              style: TextStyle(
                                color: AppColors.main,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 20),

                        Row(
                          children: [
                            Icon(
                              Icons.access_time,
                              color: AppColors.main,
                              size: 24,
                            ),
                            SizedBox(width: 15),
                            Text(
                              "8:00 PM",
                              style: TextStyle(
                                color: AppColors.main,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 40),

                // Edit and Delete Buttons
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            MovePage.gotoAddpage(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.grey,
                            foregroundColor: AppColors.main,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: BorderSide(color: AppColors.main),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.edit, size: 19),
                              SizedBox(width: 8),
                              Text("Edit"),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(width: 15),

                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: click,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.grey,
                            foregroundColor: Colors.red,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: BorderSide(color: Colors.red),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.delete_outline, size: 19),
                              SizedBox(width: 8),
                              Text("Delete"),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
