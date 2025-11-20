import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projekkelompok/main.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const FashionApp());

    expect(find.text('Fashion Catalog'), findsWidgets);

    expect(find.byType(Scaffold), findsWidgets);
  });
}
