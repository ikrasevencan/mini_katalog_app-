// Basit bir "smoke test": uygulamanın hatasız açılıp
// Discover ekranını gösterdiğini kontrol eder.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mini_katalog_app/main.dart';

void main() {
  testWidgets('Uygulama açılıyor ve Discover ekranı görünüyor',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiniKatalogApp());

    // Discover başlığının ekranda olduğunu doğrula.
    expect(find.text('Discover'), findsOneWidget);
  });
}