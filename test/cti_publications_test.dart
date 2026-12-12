import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_portfolio/features/cybersecurity/cybersecurity_section.dart';

void main() {
  testWidgets('research section is a single side-interest card without dead-end links',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(child: CybersecuritySection()),
      ),
    ));
    expect(find.text('Research'), findsOneWidget);
    expect(find.text('Threat intelligence research'), findsOneWidget);
    expect(find.text('View Research Publications'), findsNothing);
  });
}
