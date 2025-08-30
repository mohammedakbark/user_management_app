import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod/src/async_notifier.dart';
import 'package:zilmoney/models/user.dart';
import 'package:zilmoney/repo/get_all_users_repo_imp.dart';

class UsersListProvider extends AsyncNotifier<List<UserModel>> {
  @override
  FutureOr<List<UserModel>> build() {
    return getUsers();
  }

  Future<List<UserModel>> getUsers() async {
    try {
      state = AsyncValue.loading();
      final response = await GetAllUsersRepoImp().getUsers();

      if (response != null) {
        final data = response.data as List;
        final list = data.map((e) => UserModel.fromJson(e)).toList();
        state = AsyncValue.data(list);
        return list;
      } else {
        state = AsyncValue.error("No Data", StackTrace.empty);

        return [];
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.empty);

      return [];
    }
  }
}

final userProviderController =
    AsyncNotifierProvider<UsersListProvider, List<UserModel>>(
      () => UsersListProvider(),
    );
