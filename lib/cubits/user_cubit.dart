import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/user.dart';

class UserState {

  UserState({this.user, this.isLoading = false});
  final User? user;
  final bool isLoading;

  UserState copyWith({User? user, bool? isLoading}) {
    return UserState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserState()) {
    loadUser();
  }

  Future<void> loadUser() async {
    emit(state.copyWith(isLoading: true));
    final Box<User> box = Hive.box<User>('users');
    final User? user = box.get('currentUser');
    emit(state.copyWith(user: user, isLoading: false));
  }

  Future<void> saveUser(String email, String password) async {
    emit(state.copyWith(isLoading: true));
    final User user = User(email: email, password: password);
    final Box<User> box = Hive.box<User>('users');
    await box.put('currentUser', user);
    emit(state.copyWith(user: user, isLoading: false));
  }
}
