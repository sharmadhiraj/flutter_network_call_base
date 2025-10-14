import 'dart:async';

import 'package:flutter/material.dart';

abstract class BaseStatefulWidget extends StatefulWidget {
  const BaseStatefulWidget({Key? key}) : super(key: key);

  String getTitle();

  Widget body(dynamic data);

  Future<dynamic> future();

  @override
  State<BaseStatefulWidget> createState() => BaseState();
}

class BaseState extends State<BaseStatefulWidget> {
  late final String title;
  late final Future<dynamic> future;

  @override
  void initState() {
    super.initState();
    title = widget.getTitle();
    future = widget.future();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: FutureBuilder(
        future: future,
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          return snapshot.connectionState == ConnectionState.done
              ? snapshot.hasData
                  ? widget.body(snapshot.data)
                  : InkWell(
                      child: Center(
                        child: Text("Failed to connect ! Tap to retry !!"),
                      ),
                      onTap: () => setState(() => future = widget.future()),
                    )
              : Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
