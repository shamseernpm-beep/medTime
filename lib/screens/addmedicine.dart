import 'package:flutter/material.dart';
import 'package:med_time/Widgets/custom_textform.dart';
import 'package:med_time/Widgets/dosage_button.dart';
import 'package:med_time/Widgets/elevatedbutton.dart';
import 'package:med_time/color/color.dart';
import 'package:med_time/Widgets/date_field.dart';
import 'package:med_time/Widgets/time_field.dart';
import 'package:med_time/routes/navigator.dart';
import 'package:med_time/model/medicine_model.dart';
import 'package:med_time/service/medicine_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class Add extends StatefulWidget {
  final MedicineModel? medicine;
  const Add({super.key, this.medicine});

  @override
  State<Add> createState() => _AddState();
}

class _AddState extends State<Add> {
  Future<void> saveMedicine() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (startDate == null || endDate == null || selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select dates and time")),
      );
      return;
    }

    final existingMedicine = widget.medicine;

    // Edit the existing medicine
    if (existingMedicine != null) {
      existingMedicine.medicineName = medicineNameController.text;
      existingMedicine.dosage = selectedDosage;
      existingMedicine.startDate = startDate!;
      existingMedicine.endDate = endDate!;
      existingMedicine.hour = selectedTime!.hour;
      existingMedicine.minute = selectedTime!.minute;

      await existingMedicine.save();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Medicine updated successfully")),
      );

      Navigator.pop(context);
      return;
    }

    // Add a new medicine
    final user = await SharedPreferences.getInstance();
    final userId = user.getString("currentUserId");

    if (userId == null) return;

    MedicineModel medicine = MedicineModel(
      id: Uuid().v4(),
      userId: userId,
      medicineName: medicineNameController.text,
      dosage: selectedDosage,
      startDate: startDate!,
      endDate: endDate!,
      hour: selectedTime!.hour,
      minute: selectedTime!.minute,
      status: "Pending",
    );

    await MedicineService().addMedicine(medicine);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Medicine saved successfully")),
    );

    MovePage.gotoNavigationBar(context);
  }

  final formKey = GlobalKey<FormState>();

  final medicineNameController = TextEditingController();
  final dosageController = TextEditingController();

  String selectedDosage = "1 Tab";

  DateTime? startDate;
  DateTime? endDate;
  TimeOfDay? selectedTime;

  @override
  void dispose() {
    medicineNameController.dispose();
    dosageController.dispose();
    super.dispose();
  }

  Future<void> selectDate(bool isStartDate) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: isStartDate
          ? (startDate ?? DateTime.now())
          : (endDate ?? startDate ?? DateTime.now()),
      firstDate: isStartDate ? DateTime(2020) : (startDate ?? DateTime(2020)),
      lastDate: DateTime(2035),
    );
    if (pickedDate != null) {
      setState(() {
        if (isStartDate) {
          startDate = pickedDate;

          if (endDate != null && endDate!.isBefore(startDate!)) {
            endDate = null;
          }
        } else {
          endDate = pickedDate;
        }
      });
    }
  }

  Future<void> selectTime() async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      setState(() {
        selectedTime = pickedTime;
      });
    }
  }

  @override
  void initState() {
    super.initState();

    final medicine = widget.medicine;

    if (medicine != null) {
      medicineNameController.text = medicine.medicineName;
      selectedDosage = medicine.dosage;
      startDate = medicine.startDate;
      endDate = medicine.endDate;
      selectedTime = TimeOfDay(hour: medicine.hour, minute: medicine.minute);
    }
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
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.arrow_back_ios),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          widget.medicine == null
                              ? "Add Medicine"
                              : "Edit Medicine",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Center(
                  child: CircleAvatar(
                    radius: 55,
                    backgroundColor: AppColors.main,
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/medicinelogo.png',
                        width: 80,
                        height: 80,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Form(
                  key: formKey,
                  child: Column(
                    children: [
                      CustomTextForm(
                        hintText: "Medicine Name",
                        controller: medicineNameController,
                        prefixIcon: Icons.medication_liquid_outlined,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "please enter medicine name";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Select Dosage",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    DosageButton(
                      dosage: "½ Tab",
                      isSelected: selectedDosage == "½ Tab",
                      onTap: () {
                        setState(() {
                          selectedDosage = "½ Tab";
                        });
                      },
                    ),
                    SizedBox(width: 10),

                    DosageButton(
                      dosage: "1 Tab",
                      isSelected: selectedDosage == "1 Tab",
                      onTap: () {
                        setState(() {
                          selectedDosage = "1 Tab";
                        });
                      },
                    ),
                    SizedBox(width: 10),

                    DosageButton(
                      dosage: "2 Tab",
                      isSelected: selectedDosage == "2 Tab",
                      onTap: () {
                        setState(() {
                          selectedDosage = "2 Tab";
                        });
                      },
                    ),
                  ],
                ),
                SizedBox(height: 30),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Date",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),

                CustomDateField(
                  hintText: "Select Start Date",
                  selectedDate: startDate,
                  onTap: () {
                    selectDate(true);
                  },
                ),
                SizedBox(height: 15),

                CustomDateField(
                  hintText: "Select End Date",
                  selectedDate: endDate,
                  onTap: () {
                    selectDate(false);
                  },
                ),
                SizedBox(height: 30),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Time",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),

                CustomTimeField(
                  selectedTime: selectedTime,
                  onTap: () {
                    selectTime();
                  },
                ),
                SizedBox(height: 30),
                CustomButton(
                  buttonText: widget.medicine == null
                      ? "Save Medicine"
                      : "Update Medicine",
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      saveMedicine();
                    }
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
