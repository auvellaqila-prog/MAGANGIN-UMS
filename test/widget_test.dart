// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:magangin/main.dart';

void main() {
  testWidgets('MAGANGIN home smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('MAGANGIN'), findsOneWidget);
    expect(find.text('Sistem Pengelolaan Magang UMS'), findsOneWidget);
    expect(find.text('Pengajuan Saya'), findsOneWidget);
    expect(find.text('Form Pengajuan Magang'), findsOneWidget);
    expect(find.text('Status Pengajuan'), findsOneWidget);
  });

  testWidgets('Logbook supports viewing and editing an activity', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Logbook').last);
    await tester.pumpAndSettle();

    expect(find.text('Tambah Aktivitas Logbook'), findsOneWidget);
    expect(find.text('Daftar Logbook'), findsOneWidget);
    expect(find.text('Perbaikan tampilan dashboard'), findsOneWidget);

    final detailsButton = find.text('Lihat Detail').first;
    await tester.ensureVisible(detailsButton);
    await tester.tap(detailsButton);
    await tester.pumpAndSettle();
    expect(find.text('Detail Logbook'), findsOneWidget);
    expect(find.text('Pengujian fitur aplikasi'), findsWidgets);
    await tester.tap(find.text('Tutup'));
    await tester.pumpAndSettle();

    final editButton = find.text('Edit').first;
    await tester.ensureVisible(editButton);
    await tester.tap(editButton);
    await tester.pumpAndSettle();
    expect(find.text('Edit Logbook'), findsOneWidget);
    await tester.tap(find.text('Simpan Perubahan'));
    await tester.pumpAndSettle();
    expect(find.text('Perubahan logbook berhasil disimpan.'), findsOneWidget);
  });

  testWidgets('Consultation history opens a chat and sends a message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Konsultasi').last);
    await tester.pumpAndSettle();

    expect(find.text('Buat Konsultasi Baru'), findsOneWidget);
    expect(find.text('Riwayat Konsultasi'), findsOneWidget);
    expect(find.text('Review rancangan sistem'), findsOneWidget);

    final messageButton = find.text('Pesan').first;
    await tester.ensureVisible(messageButton);
    await tester.tap(messageButton);
    await tester.pumpAndSettle();
    expect(find.text('Percakapan Konsultasi'), findsOneWidget);

    await tester.enterText(
      find.byWidgetPredicate(
        (widget) =>
            widget is TextField &&
            widget.decoration?.hintText == 'Ketik pesan konsultasi...',
      ),
      'Terima kasih, Pak.',
    );
    await tester.tap(find.byTooltip('Kirim pesan'));
    await tester.pumpAndSettle();
    expect(find.text('Terima kasih, Pak.'), findsOneWidget);
  });

  testWidgets('Student opportunity details open from the opportunity list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Peluang Magang').last);
    await tester.pumpAndSettle();

    expect(find.text('Peluang Magang Tersedia'), findsOneWidget);
    expect(find.text('Pengembangan Website'), findsOneWidget);

    await tester.tap(find.text('Lihat Detail Peluang'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Peluang Magang'), findsOneWidget);
    expect(find.text('Surakarta'), findsOneWidget);
    expect(find.text('Ajukan Magang'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.text('Detail Peluang Magang'), findsNothing);
  });
}
