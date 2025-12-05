import 'package:flutter/material.dart';
import 'package:lovoj/find_fabric/event/find_fabric_event.dart';

class FindFabricSearchLikeEvent extends FindFabricEvent {
  final String token;
  final bool isLike;
  final BuildContext context;

  FindFabricSearchLikeEvent(
      {required this.token, required this.isLike, required this.context});
  @override
  List<Object?> get props => [token, isLike, context];

  FindFabricSearchLikeEvent copyWith({
    String? token,
    bool? isLike,
  }) {
    return FindFabricSearchLikeEvent(
      token: token ?? this.token,
      context: context,
      isLike: isLike ?? this.isLike,
    );
  }
}
