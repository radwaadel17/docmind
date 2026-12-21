import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:docmind/main.dart';

void main() {
  testWidgets('DocMind smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DocMind());
    expect(find.byType(Scaffold), findsOneWidget);
  });
}
