import 'package:devfolio/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('portfolio renders and theme toggle works',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DevFolioApp());
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('profile-name')), findsOneWidget);
    expect(find.text('HELLO, I’M'), findsNothing);
    expect(find.text('About my journey'), findsOneWidget);
    expect(find.textContaining('full-stack development'), findsOneWidget);
    expect(find.byKey(const Key('profile-image')), findsOneWidget);
    expect(find.byType(CircleAvatar), findsOneWidget);
    expect(find.byType(Card), findsWidgets);
    expect(find.byType(Flexible), findsWidgets);
    expect(find.byKey(const Key('theme-toggle')), findsOneWidget);

    final MaterialApp before =
        tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(before.themeMode, ThemeMode.light);

    await tester.tap(find.byKey(const Key('theme-toggle')));
    await tester.pumpAndSettle();

    final MaterialApp after =
        tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(after.themeMode, ThemeMode.dark);
  });

  testWidgets('page scrolls to the contact action',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const DevFolioApp());
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('get-in-touch-button')));
    await tester.pumpAndSettle();

    expect(find.text('Let’s connect'), findsOneWidget);
    expect(find.text('Start a conversation'), findsOneWidget);
    expect(find.text('github.com/tech-raffay'), findsOneWidget);
    expect(find.textContaining('Made with'), findsNothing);
  });
}
