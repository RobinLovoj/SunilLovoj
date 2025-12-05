import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:lovoj/app/csc_list/model/csc_model.dart';

class CscEvent extends Equatable {
  CscEvent();
  @override
  List<Object> get props => [];
}

class CscListEvent extends CscEvent {}

class FullAddressEvent extends CscEvent {
  final String latitude;
  final String longitude;
  FullAddressEvent({
    required this.latitude,
    required this.longitude,
  });
}

ValueNotifier<List<CscModel>> countryList = ValueNotifier<List<CscModel>>([]);
