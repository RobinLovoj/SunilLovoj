import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AccessoriesSetupEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AccessoriesSetupAddEvent extends AccessoriesSetupEvent {
  final BuildContext context;
  final String gender;
  final String productName;
  final List<String> productImage;
  final String productPrice;
  final String productNumber;
  final String quantity;
  final String sacCode;
  final String description;
  final bool isUpdate;
  final String id;

  AccessoriesSetupAddEvent({
    required this.gender,
    required this.context,
    required this.productName,
    required this.productImage,
    required this.productPrice,
    required this.productNumber,
    required this.quantity,
    required this.sacCode,
    required this.description,
    required this.isUpdate,
    required this.id,
  });

  AccessoriesSetupAddEvent copyWith({
    BuildContext? context,
    String? gender,
    String? productName,
    List<String>? productImage,
    String? productPrice,
    String? productNumber,
    String? quantity,
    String? sacCode,
    String? description,
    bool? isUpdate,
    String? id,
  }) {
    return AccessoriesSetupAddEvent(
      context: context ?? this.context,
      gender: gender ?? this.gender,
      productName: productName ?? this.productName,
      productImage: productImage ?? this.productImage,
      productPrice: productPrice ?? this.productPrice,
      productNumber: productNumber ?? this.productNumber,
      quantity: quantity ?? this.quantity,
      sacCode: sacCode ?? this.sacCode,
      description: description ?? this.description,
      isUpdate: isUpdate ?? this.isUpdate,
      id: id ?? this.id,
    );
  }
}

class AccessoriesSetupGallaryEvent extends AccessoriesSetupEvent {
  final String storeId;
  final int page;
  final String? search;
  AccessoriesSetupGallaryEvent({
    required this.storeId,
    required this.page,
    this.search,
  });
}

class AccessoriesDeleteEvent extends AccessoriesSetupEvent {
  final String id;
  final VoidCallback onDelete;

  AccessoriesDeleteEvent({
    required this.id,
    required this.onDelete,
  });

  AccessoriesDeleteEvent copyWith({
    String? id,
    VoidCallback? onDelete,
  }) {
    return AccessoriesDeleteEvent(
      id: id ?? this.id,
      onDelete: onDelete ?? this.onDelete,
    );
  }
}
