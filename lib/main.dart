import 'package:flutter/material.dart';
import 'package:flutter_network_call_base/screens/user_list.dart';

void main() => runApp(FlutterNetworkCallApp());

class FlutterNetworkCallApp extends StatelessWidget {
  const FlutterNetworkCallApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: UserListScreen(),
      theme: ThemeData(useMaterial3: false),
    );
  }
}
