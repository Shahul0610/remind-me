//flutter and dart imports
import 'package:flutter/material.dart';
//package imports
import 'package:flutter_screenutil/flutter_screenutil.dart';
//relative imports
import '../../../../core/constants/strings.dart';
import 'common_textfield_widget.dart';

class AddEventWidget extends StatefulWidget {
  const AddEventWidget({super.key});

  @override
  State<AddEventWidget> createState() => _AddEventWidgetState();
}

class _AddEventWidgetState extends State<AddEventWidget> {
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  @override
  void dispose() {
    dateController.dispose();
    timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          children: [
            CommonTextfield(
              icon: Icons.file_present_sharp,
              title: AppConstants.eventTitle,
              hintText: AppConstants.eventHint,
            ),
            CommonTextfield(
              maxLines: 3,
              icon: Icons.edit_document,
              title: AppConstants.description,
              hintText: AppConstants.descriptionHint,
            ),
            Row(
              children: [
                Expanded(
                  child: CommonTextfield(
                    controller: dateController,
                    showCursor: false,
                    icon: Icons.calendar_month,
                    title: AppConstants.eventDate,
                    hintText: AppConstants.selectDate,
                    trailingIcon: Icons.calendar_month,
                    onTrailingTap: () {
                      pickDate(context);
                    },
                  ),
                ),
                5.horizontalSpace,
                Expanded(
                  child: CommonTextfield(
                    controller: timeController,
                    showCursor: false,
                    icon: Icons.more_time_sharp,
                    title: AppConstants.eventTime,
                    hintText: AppConstants.selectTime,
                    trailingIcon: Icons.access_time,
                    onTrailingTap: () {
                      pickTime(context);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> pickDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.purple, // Header background & selected date
              onPrimary: Colors.white, // Header text color
              onSurface: Colors.black, // Default text color
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.purple, // OK & Cancel button color
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      setState(() {
        dateController.text =
            "${pickedDate.day.toString().padLeft(2, '0')}/${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year}";
      });
    }
  }

  Future<void> pickTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.purple,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: Colors.purple),
            ),
          ),
          child: child!,
        );
      },
    );
    if (pickedTime != null) {
      setState(() {
        timeController.text = pickedTime.format(context);
      });
    }
  }
}
