import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hum_shajar/main.dart';
import 'package:hum_shajar/book_data.dart';

void main() {
  testWidgets('App transitions from splash to main shell and switches tabs', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const HumShajarApp());

    // Splash screen shows book title initially.
    expect(find.text('ہم شجر'), findsOneWidget);

    // Advance past splash animation timers (3.5s + 2.5s + 0.8s + 1.0s).
    await tester.pump(const Duration(milliseconds: 3600));
    await tester.pump(const Duration(milliseconds: 2600));
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();

    // Default Book tab shows book title and bottom icon navbar.
    expect(find.text('ہم شجر'), findsOneWidget);
    expect(find.byIcon(Icons.menu_book_rounded), findsOneWidget);
    expect(find.byIcon(Icons.search_outlined), findsOneWidget);
    expect(find.byIcon(Icons.person_outline_rounded), findsOneWidget);
    expect(find.byIcon(Icons.contact_mail_outlined), findsOneWidget);

    // Tap Poet tab icon.
    await tester.tap(find.byIcon(Icons.person_outline_rounded));
    await tester.pumpAndSettle();
    expect(find.text('بکھرتی پتیاں جھک کر سمیٹنے والے'), findsOneWidget);
    expect(find.text('پسِ ورق — کتاب کا آخری صفحہ'), findsNothing);

    // Tap Contact tab icon and verify poet, publisher, and developer info.
    await tester.tap(find.byIcon(Icons.contact_mail_outlined));
    await tester.pumpAndSettle();
    expect(find.text('کولاج پبلی کیشنز، لاہور'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('ریان مدثر'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('ریان مدثر'), findsOneWidget);
  });

  test('Book data contains all 61 ghazal chapter items (60 ghazals + 1 standalone couplet)', () {
    final ghazalChapter = bookChapters.firstWhere((c) => c.id == 'ghazal');
    expect(ghazalChapter.poems.length, 61);
  });
}
