// ignore_for_file: unused_element

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'custom_input_date_picker.dart';

class DatePickerPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select Date'),
      ),
      body: CustomInputDatePicker(
        hintText: 'Select Date',
        label: 'Date',
        onDateSelected: (String value) {
          print('Selected date: $value');
        },
      ),
    );
  }
}

class name extends StatefulWidget {
  final String? selectedDate;
  final String hintText;
  final ValueChanged<String> onDateSelected;
  const name({
    super.key,
    this.selectedDate,
    required this.hintText,
    required this.onDateSelected,
  });

  @override
  State<name> createState() => _nameState();
}

class _nameState extends State<name> {
  late String selectedDateString = "";

  @override
  void initState() {
    super.initState();
    selectedDateString = widget.selectedDate ?? widget.hintText;
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: widget.selectedDate != null ? DateFormat("dd-MM-yyyy hh:mm:ss").parse(widget.selectedDate!) : DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      String pickedDateString = DateFormat('dd-MM-yyyy').format(pickedDate);
      setState(() {
        selectedDateString = pickedDateString;
        widget.onDateSelected(selectedDateString);
      });
    }
  }

  @override
  Widget build(Object context) {
    throw UnimplementedError();
  }
}
