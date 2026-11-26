import 'package:flutter/material.dart';
import 'package:flutter_network_call_base/features/users/user_list_screen.dart';

void main() => runApp(const NetworkCallApp());

class NetworkCallApp extends StatelessWidget {
  const NetworkCallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Network Call Base",
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const UserListScreen(),
    );
  }
}
