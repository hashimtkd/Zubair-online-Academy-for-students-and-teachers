import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/chat_model.dart';
import '../../../data/services/mock_data_service.dart';

// Events
abstract class ChatEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadChatHistoryEvent extends ChatEvent {
  final String batchId;
  LoadChatHistoryEvent(this.batchId);
  @override
  List<Object?> get props => [batchId];
}

class SendMessageEvent extends ChatEvent {
  final ChatMessageModel message;
  SendMessageEvent(this.message);
  @override
  List<Object?> get props => [message];
}

// State
class ChatState extends Equatable {
  final List<ChatMessageModel> messages;
  final bool isLoading;

  const ChatState({
    this.messages = const [],
    this.isLoading = false,
  });

  @override
  List<Object?> get props => [messages, isLoading];
}

// BLoC
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc() : super(const ChatState()) {
    on<LoadChatHistoryEvent>(_onLoadHistory);
    on<SendMessageEvent>(_onSendMessage);
  }

  void _onLoadHistory(LoadChatHistoryEvent event, Emitter<ChatState> emit) async {
    emit(const ChatState(isLoading: true));
    await Future.delayed(const Duration(milliseconds: 500));
    emit(ChatState(messages: MockDataService.chatHistory, isLoading: false));
  }

  void _onSendMessage(SendMessageEvent event, Emitter<ChatState> emit) {
    final updatedMessages = List<ChatMessageModel>.from(state.messages)..add(event.message);
    emit(ChatState(messages: updatedMessages));
  }
}
