import 'package:flutter/material.dart';

List<DashboarUIList> dashBoardUiList = [
  DashboarUIList(
      key: 'sales',
      image: 'assets/images/dollerImg.png',
      title: 'Total Sales',
      price: '0',
      persantage: '0%',
      month: 'Vs last month'),
  DashboarUIList(
      key: 'expenses',
      image: 'assets/images/dollerImg.png',
      title: 'Total Expenses',
      price: '0',
      persantage: '0%',
      month: 'Vs last month'),
  DashboarUIList(
      key: 'customers',
      image: 'assets/images/totalCustomer.png',
      title: 'Total Customers',
      price: '0',
      persantage: '0%',
      month: 'Vs last month'),
  DashboarUIList(
      key: 'orders',
      image: 'assets/images/totalOrders.png',
      title: 'Total Orders',
      price: '0',
      persantage: '0%',
      month: 'Vs last month'),
];

class DashboarUIList {
  String key;
  String? image;
  String? title;
  String? price;
  String? persantage;
  String? month;
  DashboarUIList({
    required this.key,
    this.image,
    this.title,
    this.price,
    this.persantage,
    this.month,
  });
}

class RecentOrderDetails {
  final String orderId;
  final String emailId;
  final String date;
  final String? productname;
  final String customerName;
  final String totalAmount;
  final String? status;
  final Color? color;

  RecentOrderDetails({
    required this.orderId,
    required this.customerName,
    required this.totalAmount,
    this.status,
    this.color,
    required this.emailId,
    required this.date,
    this.productname,
  });
}
