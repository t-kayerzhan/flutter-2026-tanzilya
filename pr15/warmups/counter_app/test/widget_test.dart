import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:counter_app/main.dart';
import 'package:counter_app/models/counter_model.dart';

void main() {
  testWidgets('Both screens share the counter', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CounterModel(),
        child: const MyApp(),
      ),
    );

    await tester.tap(find.text('Increment'));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Second screen'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Increment'));
    await tester.pump();

    expect(find.text('2'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(find.text('2'), findsOneWidget);
  });
}
