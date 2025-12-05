// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

class ReusableExpendingSearchBar extends StatefulWidget {
  ReusableExpendingSearchBar({
    super.key,
    required this.onChanged,
    required this.hintText,
    required this.editTextController,
    this.width = 200,
    this.iconSize = 35,
    this.gutter = 20,
    this.animationDuration = const Duration(milliseconds: 500),
    this.animationCurve = Curves.fastOutSlowIn,
    this.textFieldAnimationDuration = const Duration(milliseconds: 200),
    this.textFieldAnimationCurve = Curves.easeInOut,
    this.iconBoxShadow,
    this.iconColor = const Color(0xff47E10C),
    this.iconBackgroundColor = const Color(0xff353535),
    this.boxShadow = const [
      BoxShadow(
        color: Colors.black38,
        spreadRadius: 4,
        blurRadius: 2,
        offset: Offset(0, 2),
      ),
    ],
    this.backgroundColor = const Color(0xff101010),
    required this.onSearch,
  });

  final ValueChanged? onChanged;
  final VoidCallback onSearch;
  final double? width;
  final double? iconSize;
  final double? gutter;
  final String? hintText;
  final Duration animationDuration;
  final Cubic animationCurve;
  final Duration textFieldAnimationDuration;
  final Cubic textFieldAnimationCurve;
  TextEditingController? editTextController;

  final List<BoxShadow>? iconBoxShadow;

  final Color iconColor;

  final Color iconBackgroundColor;

  final List<BoxShadow>? boxShadow;

  final Color backgroundColor;

  @override
  State<ReusableExpendingSearchBar> createState() => _ReusableExpendingSearchBarState();
}

class _ReusableExpendingSearchBarState extends State<ReusableExpendingSearchBar> {
  bool isSearchbarHidden = true;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (!isSearchbarHidden) {
          widget.onSearch;
        }
        setState(() {
          isSearchbarHidden = !isSearchbarHidden;
        });
      },
      child: AnimatedContainer(
        width: isSearchbarHidden ? widget.iconSize : widget.width! + (widget.gutter as double),
        duration: widget.animationDuration,
        curve: widget.animationCurve,
        padding: isSearchbarHidden ? const EdgeInsets.all(0) : const EdgeInsets.only(left: 14),
        decoration: BoxDecoration(
          color: widget.backgroundColor,
          borderRadius: const BorderRadius.all(Radius.circular(30)),
          // boxShadow: widget.boxShadow,
        ),
        child: Stack(
          children: [
            AnimatedContainer(
              width: isSearchbarHidden ? 0.0 : widget.width! - (widget.iconSize as double),
              height: widget.iconSize,
              duration: widget.textFieldAnimationDuration,
              curve: widget.textFieldAnimationCurve,
              child: TextField(
                controller: widget.editTextController,
                onChanged: widget.onChanged,
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  border: InputBorder.none,
                ),
              ),
            ),
            Positioned(
              right: 0,
              child: InkWell(
                borderRadius: const BorderRadius.all(Radius.circular(30)),
                child: Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: SvgPicture.asset(SvgImages.search, fit: BoxFit.none),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
