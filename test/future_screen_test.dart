import 'package:flutter/material.dart';
import 'package:flutter_network_call_base/widgets/future_screen.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets("shows loading, then data", (tester) async {
    await tester.pumpWidget(_app(() async => "hello"));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text("hello"), findsOneWidget);
  });

  testWidgets("shows error, then recovers on retry", (tester) async {
    var calls = 0;
    await tester.pumpWidget(
      _app(() async {
        if (++calls == 1) throw Exception("fail");
        return "ok";
      }),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining("Failed to load"), findsOneWidget);
    await tester.tap(find.byType(TextButton));
    await tester.pumpAndSettle();
    expect(find.text("ok"), findsOneWidget);
  });
}

Widget _app(Future<String> Function() load) {
  return MaterialApp(
    home: FutureScreen<String>(
      title: "Test",
      load: load,
      builder: (context, data) => Text(data),
    ),
  );
}
