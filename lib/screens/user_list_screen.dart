import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zilmoney/providers/users_list_provider.dart';

class UserListScreen extends ConsumerWidget {
  const UserListScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final controller = ref.watch(userProviderController);
    return Scaffold(
      body: controller.when(
        data: (data) => ListView.builder(
          itemBuilder: (context, index) =>
              ListTile(title: Text(data[index].name)),
        ),
        error: (error, stackTrace) => Text(error.toString()),
        loading: () => CircularProgressIndicator(),
      ),
    );
  }
}
