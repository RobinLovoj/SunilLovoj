import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ReadyMadeEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ReadyMadeAddEvent extends ReadyMadeEvent {
  final BuildContext context;
  final String gender;
  final String productName;
  final String productPrice;
  final String? productNumber;
  final List<String> productImage;
  final String sacCode;
  final String description;
  final List<ReadyMadeSizeMap> sizes;
  final bool isUpdate;
  final String id;
  final String? productCategory;
  final String location;
  final String productDiscount;
  final String productColor;
  final String fabricUse;

  ReadyMadeAddEvent({
    required this.context,
    required this.gender,
    required this.productName,
    required this.productPrice,
    this.productNumber,
    required this.productImage,
    required this.sacCode,
    required this.description,
    required this.sizes,
    required this.isUpdate,
    required this.id,
    this.productCategory,
    required this.location,
    required this.productDiscount,
    required this.productColor,
    required this.fabricUse,
  });

  ReadyMadeAddEvent copyWith({
    String? gender,
    String? productName,
    String? productPrice,
    String? productNumber,
    List<String>? productImage,
    String? sacCode,
    String? description,
    List<ReadyMadeSizeMap>? sizes,
    bool? isUpdate,
    String? id,
    String? productCategory,
    String? location,
    String? productDiscount,
    String? productColor,
    String? fabricUse,
    BuildContext? context,
  }) {
    return ReadyMadeAddEvent(
      context: context ?? this.context,
      gender: gender ?? this.gender,
      productName: productName ?? this.productName,
      productPrice: productPrice ?? this.productPrice,
      productNumber: productNumber ?? this.productNumber,
      productImage: productImage ?? this.productImage,
      sacCode: sacCode ?? this.sacCode,
      description: description ?? this.description,
      sizes: sizes ?? this.sizes,
      isUpdate: isUpdate ?? this.isUpdate,
      id: id ?? this.id,
      productCategory: productCategory ?? this.productCategory,
      location: location ?? this.location,
      productDiscount: productDiscount ?? this.productDiscount,
      productColor: productColor ?? this.productColor,
      fabricUse: fabricUse ?? this.fabricUse,
    );
  }
}

class ReadyMadeSizeMap {
  String sizeName;
  String sizeQuantity;

  ReadyMadeSizeMap({required this.sizeName, required this.sizeQuantity});
}

class ReadyMadeGallaryEvent extends ReadyMadeEvent {
  final String storeId;
  final int page;
  final String? search;
  ReadyMadeGallaryEvent({required this.storeId, required this.page, this.search});

  ReadyMadeGallaryEvent copyWith({
    String? storeId,
    int? page,
    String? search,
  }) {
    return ReadyMadeGallaryEvent(
      storeId: storeId ?? this.storeId,
      page: page ?? this.page,
      search: search ?? this.search,
    );
  }
}

class ReadymadeDeleteEvent extends ReadyMadeEvent {
  final String id;
  final VoidCallback onDelete;
  ReadymadeDeleteEvent({
    required this.id,
    required this.onDelete,
  });

  ReadymadeDeleteEvent copyWith({
    String? id,
    VoidCallback? onDelete,
  }) {
    return ReadymadeDeleteEvent(
      id: id ?? this.id,
      onDelete: onDelete ?? this.onDelete,
    );
  }
}
