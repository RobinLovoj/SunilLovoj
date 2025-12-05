// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NumberStepper extends StatelessWidget {
  final double width;
  final totalSteps;
  final int curStep;
  final Color stepCompleteColor;
  final Color currentStepColor;
  final Color inactiveColor;
  final double lineWidth;

  NumberStepper({
    required Key key,
    required this.width,
    required this.curStep,
    required this.stepCompleteColor,
    required this.totalSteps,
    required this.inactiveColor,
    required this.currentStepColor,
    required this.lineWidth,
  })  : assert(curStep > 0 == true && curStep <= totalSteps + 1),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: 10.h,
      ),
      child: Row(
        children: _steps(),
      ),
    );
  }

  getCircleColor(i) {
    var color;
    if (i + 1 < curStep) {
      color = Color(0xff009F10);
    } else if (i + 1 == curStep) {
      color = currentStepColor;
    } else if (i == curStep) {
    } else {
      color = Colors.white;
    }
    return color;
  }

  getBorderColor(i) {
    var color;
    if (i + 1 < curStep) {
      color = Color(0xff009F10);
    } else if (i + 1 == curStep)
      color = currentStepColor;
    else
      color = inactiveColor;

    return color;
  }

  getLineColor(i) {
    var color = curStep > i + 1 ? Color(0xff009F10) : Colors.grey[200];
    return color;
  }

  getColorForText(i) {
    var color;
    if (i + 1 < curStep) {
      color = Color(0xff009F10);
    } else {
      color = Colors.black;
    }
    return color;
  }

  List<Widget> _steps() {
    var list = <Widget>[];
    for (int i = 0; i < totalSteps; i++) {
      var circleColor = getCircleColor(i);
      var borderColor = getBorderColor(i);
      var lineColor = getLineColor(i);

      list.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 50.w,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    child: Text(
                      _statusActionList[i],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.0,
                        color: getColorForText(i),
                      ),
                    ),
                  ),
                  SizedBox(height: 4.0),
                  Container(
                    width: 30.0.w,
                    height: 30.0.h,
                    child: getInnerElementOfStepper(i),
                    decoration: BoxDecoration(
                      color: circleColor,
                      borderRadius: BorderRadius.all(Radius.circular(25.0)),
                      border: Border.all(
                        color: borderColor,
                        width: 1.0,
                      ),
                    ),
                  ),
                  SizedBox(height: 4.0),
                  Text(
                    stepLabels[i],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.0,
                      color: getColorForText(i),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 5,
              child: Container(
                height: lineWidth,
                color: lineColor,
              ),
            ),
          ],
        ),
      );

      // if (i != totalSteps - 1) {
      //   list.add(
      //     Expanded(
      //       flex: 1,
      //       child:
      //     ),
      //   );
      // }
    }

    return list;
  }

  Widget getInnerElementOfStepper(index) {
    if (index + 1 < curStep) {
      return Icon(
        Icons.check,
        color: Colors.white,
        size: 30.0,
      );
    } else if (index + 1 == curStep) {
      return Center(
        child: Container(
          height: 16.0,
        ),
      );
    } else {
      return Center(
        child: Container(),
      );
    }
  }

  List<String> stepLabels = [
    "Order",
    "Cutting",
    "Master",
    "Stitching",
    "QC",
    "Delivered",
  ];
  List<String> _statusActionList = [
    'Bijayfbdgsdagbgndrfed',
    'Tushar',
    'Swati',
    'Disha',
    'Mukul',
    'Mohan'
  ];
}
