import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workshop_app/main.dart'; // Pastikan nama package sesuai

void main() {
  testWidgets('Workshop app smoke test', (WidgetTester tester) async {
    // 1. Build app kita dan trigger frame.
    // Ganti MyApp() jadi WorkshopApp()
    await tester.pumpWidget(const WorkshopApp());

    // 2. Verifikasi apakah teks "Workshop Kampus" muncul di AppBar
    expect(find.text('Workshop Kampus'), findsOneWidget);

    // 3. Verifikasi apakah tombol "Daftar" ada di dalam list
    expect(find.text('Daftar'), findsAtLeastNWidgets(1));
  });
}