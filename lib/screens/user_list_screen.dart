import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zilmoney/providers/users_list_provider.dart';

class UserListScreen extends ConsumerWidget {
  const UserListScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final controller = ref.watch(userProviderController);
    return Scaffold(
      body: Center(
        child: controller.when(
          data: (data) => ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) =>
                ListTile(title: Text(data[index].name)),
          ),
          error: (error, stackTrace) =>
              Text(error.toString(), style: TextStyle(color: Colors.black)),
          loading: () => CircularProgressIndicator(),
        ),
      ),
    );
  }
}
