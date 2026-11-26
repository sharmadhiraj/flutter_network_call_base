import 'package:flutter/material.dart';
import 'package:flutter_network_call_base/data/users_api.dart';
import 'package:flutter_network_call_base/features/users/user_detail_screen.dart';
import 'package:flutter_network_call_base/models/user.dart';
import 'package:flutter_network_call_base/widgets/future_screen.dart';

class UserListScreen extends StatelessWidget {
  const UserListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureScreen<List<User>>(
      title: "Users",
      load: fetchUsers,
      builder: (context, users) => ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) => _buildUserTile(context, users[index]),
      ),
    );
  }

  Widget _buildUserTile(BuildContext context, User user) {
    return Semantics(
      button: true,
      label: "Open ${user.name}",
      child: Card(
        child: ListTile(
          leading: CircleAvatar(backgroundImage: NetworkImage(user.avatar)),
          title: Text(user.name),
          subtitle: Text(user.email),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => UserDetailScreen(user: user),
            ),
          ),
        ),
      ),
    );
  }
}
