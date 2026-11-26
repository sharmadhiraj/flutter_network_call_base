import 'package:flutter/material.dart';
import 'package:flutter_network_call_base/data/users_api.dart';
import 'package:flutter_network_call_base/models/user.dart';
import 'package:flutter_network_call_base/widgets/future_screen.dart';

class UserDetailScreen extends StatelessWidget {
  final User user;

  const UserDetailScreen({required this.user, super.key});

  @override
  Widget build(BuildContext context) {
    return FutureScreen<User>(
      title: user.name,
      load: () => fetchUser(user.id),
      builder: (context, user) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 16,
          children: [
            CircleAvatar(
              radius: 80,
              backgroundImage: NetworkImage(user.avatar),
            ),
            _buildField("Name", user.name),
            _buildField("Email", user.email),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, String value) {
    return Card(
      child: ListTile(title: Text(label), subtitle: Text(value)),
    );
  }
}
