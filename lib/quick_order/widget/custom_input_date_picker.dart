// import 'package:cotton_app/constants/Colors.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomInputDatePicker extends StatefulWidget {
  final String label;
  final String? selectedDate;
  final String hintText;
  final bool isRequired;
  final ValueChanged<String> onDateSelected;

  CustomInputDatePicker({
    super.key,
    required this.label,
    this.selectedDate,
    required this.hintText,
    this.isRequired = true,
    required this.onDateSelected,
  });

  @override
  State<CustomInputDatePicker> createState() => _CustomInputDatePickerState();
}

class _CustomInputDatePickerState extends State<CustomInputDatePicker> {
  late String selectedDateString = "";

  @override
  void initState() {
    super.initState();
    selectedDateString = widget.selectedDate ?? widget.hintText;
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: widget.selectedDate != null
          ? DateFormat("yyyy-MM-dd hh:mm:ss").parse(widget.selectedDate!)
          : DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      String pickedDateString = DateFormat('yyyy-MM-dd').format(pickedDate);
      setState(() {
        selectedDateString = pickedDateString;
        widget.onDateSelected(selectedDateString);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.label,
                style: TextStyle(
                  color: Colors.yellow,
                  fontSize: 12,
                ),
              ),
              SizedBox(
                width: 5,
              ),
              widget.isRequired
                  ? Text(
                      "*",
                      style: TextStyle(
                        color: Colors.red,
                      ),
                    )
                  : SizedBox.shrink(),
            ],
          ),
          SizedBox(
            height: 5,
          ),
          InkWell(
            onTap: () => _selectDate(context),
            child: Container(
              height: 35,
              padding: EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 10.0,
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  width: 1,
                  color: Colors.yellow,
                ),
                borderRadius: BorderRadius.circular(10.0),
                color: Theme.of(context).colorScheme.surface,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    selectedDateString != widget.hintText
                        ? selectedDateString
                        : widget.hintText,
                    style: TextStyle(
                        fontSize: 12,
                        color: selectedDateString != widget.hintText
                            ? Theme.of(context).colorScheme.secondary
                            : Theme.of(context).hintColor),
                  ),
                  Icon(
                    Icons.calendar_today_outlined,
                    color: Theme.of(context).hintColor,
                    size: 14,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
