import 'package:flutter/material.dart';

class FutureScreen<T> extends StatefulWidget {
  final String title;
  final Future<T> Function() load;
  final Widget Function(BuildContext context, T data) builder;

  const FutureScreen({
    required this.title,
    required this.load,
    required this.builder,
    super.key,
  });

  @override
  State<FutureScreen<T>> createState() => _FutureScreenState<T>();
}

class _FutureScreenState<T> extends State<FutureScreen<T>> {
  late Future<T> _future = widget.load();

  void _retry() {
    setState(() {
      _future = widget.load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: FutureBuilder<T>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.hasError) return _buildError();
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          return widget.builder(context, snapshot.requireData);
        },
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Semantics(
        button: true,
        label: "Retry",
        child: TextButton.icon(
          onPressed: _retry,
          icon: const Icon(Icons.refresh),
          label: const Text("Failed to load. Tap to retry."),
        ),
      ),
    );
  }
}
