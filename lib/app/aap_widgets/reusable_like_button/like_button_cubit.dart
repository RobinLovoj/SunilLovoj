import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'like_button_state.dart';

class LikeButtonCubit extends Cubit<LikeButtonState> {
  LikeButtonCubit() : super(LikeButtonInitial());
}
