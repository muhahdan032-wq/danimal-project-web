import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:danimal/main.dart';

void main() {
  testWidgets('opens product details and adds the selected quantity', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Masuk'));
    await tester.pump();
    await tester.enterText(
      find.byKey(const ValueKey('login-email')),
      'petlover@example.com',
    );
    await tester.enterText(
      find.byKey(const ValueKey('login-password')),
      'rahasia123',
    );
    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pump();

    await tester.tap(find.text('Belanja'));
    await tester.pumpAndSettle();
    expect(find.text('Petshop'), findsOneWidget);
    await tester.ensureVisible(find.text('Pawfect Adult'));
    await tester.tap(find.text('Pawfect Adult'));
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(ProductDetailSheet),
        matching: find.text('Pawfect Adult'),
      ),
      findsOneWidget,
    );
    expect(find.text('Deskripsi produk'), findsOneWidget);
    expect(find.text('Stok tersedia: 24'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ProductDetailSheet),
        matching: find.text('Rp89.000'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.add_rounded).last);
    await tester.pump();
    expect(find.text('2'), findsOneWidget);
    await tester.tap(find.text('Tambah ke keranjang'));
    await tester.pumpAndSettle();
    expect(
      find.text('2 Pawfect Adult ditambahkan ke keranjang'),
      findsOneWidget,
    );
  });

  testWidgets('requires login, shows consultation example, and logs out', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Selamat datang!'), findsOneWidget);

    await tester.tap(find.text('Masuk'));
    await tester.pump();
    expect(find.text('Masukkan alamat email yang valid'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('login-email')),
      'petlover@example.com',
    );
    await tester.enterText(
      find.byKey(const ValueKey('login-password')),
      'rahasia123',
    );
    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pump();

    expect(find.text('Layanan untuk anabul'), findsOneWidget);
    await tester.tap(find.text('Layanan'));
    await tester.pump();
    await tester.drag(find.byType(ListView).first, const Offset(0, -600));
    await tester.pump();
    expect(find.text('Contoh konsultasi selesai'), findsOneWidget);
    expect(find.text('Milo · Kucing, 2 tahun'), findsOneWidget);

    await tester.tap(find.text('Profil'));
    await tester.pump();
    expect(find.text('petlover@example.com'), findsOneWidget);
    await tester.drag(find.byType(ListView).last, const Offset(0, -600));
    await tester.pump();
    await tester.tap(find.text('Keluar akun'));
    await tester.pump();
    expect(find.text('Selamat datang!'), findsOneWidget);
  });
}
