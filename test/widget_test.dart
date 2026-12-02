import 'package:belajar1/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Login menolak email atau password kosong', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    await tester.tap(find.text('Login'));
    await tester.pump();

    expect(
      find.text('Isi email dan password terlebih dahulu.'),
      findsOneWidget,
    );
  });
}
