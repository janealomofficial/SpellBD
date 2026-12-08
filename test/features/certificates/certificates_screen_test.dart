import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/data/providers.dart';
import 'package:spell_bd/domain/models/certificate_model.dart';
import 'package:spell_bd/features/certificates/certificates_screen.dart';

void main() {
  group('CertificatesScreen Widget Tests', () {
    testWidgets('Locked state: displays progress bars and locked status when 0 words mastered',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            totalMasteredCountProvider.overrideWith((ref) => Future.value(120)),
            certificatesListProvider.overrideWith((ref) => Future.value([])),
          ],
          child: const MaterialApp(
            home: CertificatesScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Badges
      expect(find.text('Bronze Speller'), findsOneWidget);
      expect(find.text('Unlocked / অর্জিত'), findsOneWidget); // 120 >= 100
      expect(find.text('Silver Speller'), findsOneWidget);
      expect(find.text('120 / 250 Words'), findsOneWidget); // 120 < 250

      // Certificates (500 & 1000) locked
      expect(find.text('Certificate of Achievement (500 Words)'), findsOneWidget);
      expect(find.text('120 of 500 words mastered (24%)'), findsOneWidget);
      expect(find.text('View & Share Certificate / দেখুন'), findsNothing);
    });

    testWidgets('Unlocked state: displays certificate card and opens dialog on tap',
        (WidgetTester tester) async {
      final cert = CertificateModel(
        id: 'SPL-500-ABC123',
        milestone: 500,
        issuedAt: DateTime(2026, 11, 22),
        displayName: 'Rahim Ahmed',
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            totalMasteredCountProvider.overrideWith((ref) => Future.value(510)),
            certificatesListProvider.overrideWith((ref) => Future.value([cert])),
          ],
          child: const MaterialApp(
            home: CertificatesScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Certificate 500 should show unlocked button
      final viewButton = find.text('View & Share Certificate / দেখুন');
      expect(viewButton, findsOneWidget);

      // Tap View & Share Certificate
      await tester.tap(viewButton);
      await tester.pumpAndSettle();

      // Verify certificate dialog content
      expect(find.text('CERTIFICATE OF ACHIEVEMENT'), findsOneWidget);
      expect(find.text('Rahim Ahmed'), findsOneWidget);
      expect(find.text('SPL-500-ABC123'), findsOneWidget);
      expect(find.text('Share / শেয়ার'), findsOneWidget);
    });
  });
}
