// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:lovoj/find_fabric/event/find_fabric_event.dart';

////   Class for Find Fabric Search Event  \\\\\\
class FindFabricSearchProductEvent extends FindFabricEvent {
  final String dashNumber;

  FindFabricSearchProductEvent({
    required this.dashNumber,
  });
  @override
  List<Object?> get props => [dashNumber];

  FindFabricSearchProductEvent copyWith({
    String? token,
    String? dashNumber,
  }) {
    return FindFabricSearchProductEvent(
      dashNumber: dashNumber ?? this.dashNumber,
    );
  }
}
