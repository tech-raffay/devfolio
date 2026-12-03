import 'package:devfolio/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Home uses bottom navigation and opens a named details route',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DevFolioApp());
    await tester.pumpAndSettle();

    expect(find.text('Ideas become\ninteractive.'), findsOneWidget);
    expect(find.text('Selected work'), findsOneWidget);
    expect(find.byKey(const Key('main-navigation')), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('project-DevFolio')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('project-DevFolio')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('details-project-name')), findsOneWidget);
    expect(find.text('THE IDEA'), findsOneWidget);
    expect(find.textContaining('personal profile'), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('details-back-button')));
    await tester.tap(find.byKey(const Key('details-back-button')));
    await tester.pumpAndSettle();

    expect(find.text('Selected work'), findsOneWidget);
  });

  testWidgets('Navigator.push opens the navigation guide and pop returns',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DevFolioApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('navigation-guide-button')));
    await tester.pumpAndSettle();

    expect(find.text('Home → Details → Back'), findsOneWidget);
    expect(find.text('HOW NAVIGATION WORKS'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Selected work'), findsOneWidget);
  });

  testWidgets('Profile tab renders existing portfolio and theme toggle works',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DevFolioApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('profile-name')), findsOneWidget);
    expect(find.text('About my journey'), findsOneWidget);
    expect(find.textContaining('full-stack development'), findsOneWidget);
    expect(find.byKey(const Key('profile-image')), findsOneWidget);
    expect(find.byType(CircleAvatar), findsOneWidget);

    final MaterialApp before =
        tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(before.themeMode, ThemeMode.light);

    await tester.tap(find.byKey(const Key('theme-toggle')));
    await tester.pumpAndSettle();

    final MaterialApp after =
        tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(after.themeMode, ThemeMode.dark);
  });

  testWidgets('Settings tab has working stateful controls',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DevFolioApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Make it yours.'), findsOneWidget);
    final SwitchListTile notifications = tester.widget<SwitchListTile>(
      find.byKey(const Key('notifications-setting')),
    );
    expect(notifications.value, isTrue);

    await tester.tap(find.byKey(const Key('notifications-setting')));
    await tester.pumpAndSettle();

    final SwitchListTile updated = tester.widget<SwitchListTile>(
      find.byKey(const Key('notifications-setting')),
    );
    expect(updated.value, isFalse);
  });

  testWidgets('Profile page scrolls to the contact action',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const DevFolioApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('get-in-touch-button')));
    await tester.pumpAndSettle();

    expect(find.text('Let’s connect'), findsOneWidget);
    expect(find.text('Start a conversation'), findsOneWidget);
    expect(find.text('github.com/tech-raffay'), findsOneWidget);
    expect(find.textContaining('Made with'), findsNothing);
  });
}
