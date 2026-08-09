import 'package:equatable/equatable.dart';

sealed class ChatListBlocEvent extends Equatable{}

class ChatListLoadEvent extends ChatListBlocEvent{
    final String currentUserId;
    ChatListLoadEvent({
        required this.currentUserId,
    });
    @override
  List<Object?> get props => [];
}