import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/help_and_support/bloc/chat_state.dart';
import 'package:lovoj/help_and_support/event/chat_event.dart';
import 'package:lovoj/help_and_support/modal/chat_modal.dart';
import 'package:lovoj/help_and_support/repo/chat_repo.dart';

class ChatBloc extends Bloc<FabricModuleChatEvent, FabricChatState> {
  final ChatRepo? chatRepo;
  FabricModuleChatModal? chatData;

  ChatBloc({this.chatRepo}):super(FabricChatState()) {

  }
}
