import 'dart:async';

import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:chat_app/features/users/domain/repository/userlist_repo.dart';
import 'package:chat_app/features/users/presentation/cubit/user_list_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserListCubit extends Cubit<UserListCubitState>{
  final UserlistRepo userlistRepo;
  StreamSubscription<List<AppUser>>? _subscription;
  UserListCubit({required this.userlistRepo}) : super(UserListInitState());

  void fetchAllUser(String currentUserId){
    emit(UserListLoadingState());
    _subscription = userlistRepo.fetchAllUser(currentUserId).listen(
      (users){
        emit(UserListLoadedState(users: users));
      },
      onError: (error) {
        emit(UserListErrorState(errorMsg: error.toString()));
      },
    );
  }
@override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }

}