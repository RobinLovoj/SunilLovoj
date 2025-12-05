import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/fabric/bloc/add_fabric_bloc.dart';
import 'package:lovoj/fabric_module/fabric_home/event/fabric_module_event.dart';
import 'package:lovoj/fabric_module/fabric_home/repo/fabric_module_repo.dart';

class FabricModuleBloc extends Bloc<FabricModuleEvent, GetFabricState> {
  final FabricModuleRepo FabricRepo;

  FabricModuleBloc(this.FabricRepo) : super(GetFabricState()) {
  
  }}