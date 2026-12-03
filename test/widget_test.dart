import 'package:devfolio/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Catalog builds a dynamic grid, list and favorite state',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DevFolioApp());
    await tester.pumpAndSettle();

    expect(find.text('Tools for better\ncreative work.'), findsOneWidget);
    expect(find.text('Designed for focus'), findsOneWidget);
    expect(find.byKey(const Key('main-navigation')), findsOneWidget);
    expect(find.text('Catalog'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.byKey(const Key('product-grid')), findsOneWidget);
    expect(find.text('4 essentials · 0 favorites'), findsOneWidget);

    final Finder favorite = find.byKey(const Key('favorite-pulse-pro'));
    await tester.ensureVisible(favorite);
    await tester.pumpAndSettle();
    await tester.tap(favorite);
    await tester.pumpAndSettle();
    expect(find.text('4 essentials · 1 favorites'), findsOneWidget);

    final Finder listButton = find.byKey(const Key('show-list'));
    await tester.ensureVisible(listButton);
    await tester.pumpAndSettle();
    await tester.tap(listButton);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('product-list')), findsOneWidget);
    expect(find.byType(ListView), findsWidgets);
  });

  testWidgets('Product card passes model data to the named details route',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DevFolioApp());
    await tester.pumpAndSettle();

    final Finder product = find.byKey(const Key('product-pulse-pro'));
    await tester.ensureVisible(product);
    await tester.pumpAndSettle();
    await tester.tap(product);
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('details-product-name')), findsOneWidget);
    expect(find.text('Pulse Pro'), findsOneWidget);
    expect(find.text('Rs. 28999'), findsOneWidget);
    expect(find.byKey(const Key('details-product-image')), findsOneWidget);
    expect(find.text('PRODUCT SPECIFICATIONS'), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('product-back-button')));
    await tester.tap(find.byKey(const Key('product-back-button')));
    await tester.pumpAndSettle();

    expect(find.text('Designed for focus'), findsOneWidget);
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
