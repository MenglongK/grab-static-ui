import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grab/main.dart';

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
}
