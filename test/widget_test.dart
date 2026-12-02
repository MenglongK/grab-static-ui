import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grab/main.dart';
import 'package:grab/screens/grab_home_screen.dart';
import 'package:grab/widgets/floating_cart_button.dart';
import 'package:grab/widgets/grab_bottom_nav_bar.dart';

void main() {
  testWidgets('Grab home screen renders all key sections, filter chips and extended content', (WidgetTester tester) async {
    await tester.pumpWidget(const GrabApp());

    // Verify key elements from the Grab header and quick actions
    expect(find.text('Search places'), findsOneWidget);
    expect(find.text('Food'), findsOneWidget);
    expect(find.text('Express'), findsOneWidget);
    expect(find.text('Mart'), findsOneWidget);
    expect(find.text('Nham24'), findsOneWidget);
    expect(find.text('Car'), findsOneWidget);
    expect(find.text('Request Now'), findsOneWidget);
    expect(find.text('ABA PAY'), findsOneWidget);
    expect(find.text('Ride to airport'), findsOneWidget);

    // Verify bottom nav items
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Moments'), findsOneWidget);
    expect(find.text('Payment'), findsOneWidget);
    expect(find.text('Activity'), findsOneWidget);
    expect(find.text('Messages'), findsOneWidget);
  });

  testWidgets('Scroll behavior, filter chips, and extended feed verification', (WidgetTester tester) async {
    await tester.pumpWidget(const GrabApp());
    await tester.pumpAndSettle();

    final scrollFinder = find.byType(SingleChildScrollView).first;

    // Scroll down to reveal filter chips and initial feed items
    await tester.drag(scrollFinder, const Offset(0, -500));
    await tester.pumpAndSettle();

    // Verify filter chips appear
    expect(find.text('All'), findsOneWidget);
    expect(find.text('Near Me'), findsOneWidget);
    expect(find.text('Promo %'), findsOneWidget);
    expect(find.text('Recommended For You'), findsOneWidget);

    // Verify initial feed cards appear
    expect(find.text('Pizza Hut Kampuchea Krom'), findsOneWidget);
    expect(find.text('25th Store សន្សំម៉ុក'), findsOneWidget);
    expect(find.text('Even more protection on rides!'), findsOneWidget);
    expect(find.text('DAY ONE - RUPP'), findsOneWidget);

    // Scroll down further to reveal GrabUnlimited and additional content
    await tester.drag(scrollFinder, const Offset(0, -600));
    await tester.pumpAndSettle();

    expect(find.text('GrabUnlimited'), findsOneWidget);
    expect(find.text('1 Month Free'), findsOneWidget);

    // Scroll down further to bottom items
    await tester.drag(scrollFinder, const Offset(0, -600));
    await tester.pumpAndSettle();

    expect(find.text('Brown Coffee - BKK1'), findsOneWidget);
    expect(find.text('KOI Thé - BKK1'), findsOneWidget);

    // Scroll back up slightly to test bottom bar appearance
    await tester.drag(scrollFinder, const Offset(0, 100));
    await tester.pumpAndSettle();

    // Scroll all the way back to the top
    await tester.drag(scrollFinder, const Offset(0, 1800));
    await tester.pumpAndSettle();

    // Verify search bar is visible at top of scroll
    expect(find.text('Search places'), findsOneWidget);
  });

  testWidgets('FloatingCartButton maintains 16px bottom and right padding above GrabBottomNavBar with safe area', (WidgetTester tester) async {
    Future<void> verifyWithPadding(EdgeInsets viewPadding) async {
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(
              size: const Size(430, 932),
              padding: viewPadding,
              viewPadding: viewPadding,
            ),
            child: const GrabHomeScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final cartRect = tester.getRect(find.byType(FloatingCartButton));
      final navBarRect = tester.getRect(find.byType(GrabBottomNavBar));
      final screenRect = tester.getRect(find.byType(GrabHomeScreen));

      // Verify 16px spacing above bottom navigation bar (zero overlap)
      expect(navBarRect.top - cartRect.bottom, closeTo(16.0, 0.5));
      // Verify 16px padding from right screen edge
      expect(screenRect.right - cartRect.right, closeTo(16.0, 0.5));
    }

    // Modern iPhone safe area (bottom inset 34)
    await verifyWithPadding(const EdgeInsets.only(top: 59, bottom: 34));
    // Device without bottom safe area inset
    await verifyWithPadding(const EdgeInsets.only(top: 24, bottom: 0));
  });

  testWidgets('Feed area to the left of FloatingCartButton remains scrollable', (WidgetTester tester) async {
    await tester.pumpWidget(const GrabApp());
    await tester.pumpAndSettle();

    final cartRect = tester.getRect(find.byType(FloatingCartButton));
    final scrollView = tester.widget<SingleChildScrollView>(find.byType(SingleChildScrollView).first);
    expect(scrollView, isNotNull);

    // Drag vertically at x = 80, y = cartRect.center.dy (to the left of the floating button)
    await tester.dragFrom(Offset(80, cartRect.center.dy), const Offset(0, -300));
    await tester.pumpAndSettle();

    expect(find.text('Pizza Hut Kampuchea Krom'), findsOneWidget);
  });
}
