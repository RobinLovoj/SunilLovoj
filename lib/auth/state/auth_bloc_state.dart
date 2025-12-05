// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

 class AuthBlocState extends Equatable {
  const AuthBlocState();

  @override
  List<Object> get props => [];
}

@immutable
class AuthBlocInitial extends AuthBlocState {}

class AuthLoadinState extends AuthBlocState {}
