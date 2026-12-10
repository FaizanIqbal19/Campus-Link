import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:campuslink/main.dart';
import 'package:campuslink/services/local_app_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await LocalAppStore.initialize();
  });

  testWidgets('Login page renders', (tester) async {
    await tester.pumpWidget(const CampusLinkApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome to CampusLink'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Valid credentials open the home page', (tester) async {
    await tester.pumpWidget(const CampusLinkApp());
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'hamza@campuslink.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Hi, Hamza'), findsOneWidget);
    expect(find.text('Find your study crew'), findsOneWidget);
  });

  testWidgets('Created group appears in Explore and can be joined', (
    tester,
  ) async {
    await tester.pumpWidget(const CampusLinkApp());
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'hamza@campuslink.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.explore_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Group title'),
      'Mobile App Club',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Subject'),
      'Mobile Development',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, 'Create group'));
    await tester.pumpAndSettle();

    expect(find.text('Mobile App Club'), findsOneWidget);
    await tester.tap(find.text('Mobile App Club'));
    await tester.pumpAndSettle();
    expect(find.text('Joined'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('DSA Problem Solvers'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Join study group'));
    await tester.pumpAndSettle();

    expect(find.text('Joined'), findsOneWidget);
    final joinedId = LocalAppStore.groups.value
        .firstWhere((group) => group.title == 'DSA Problem Solvers')
        .id;
    await LocalAppStore.initialize();
    expect(LocalAppStore.hasJoined(joinedId), isTrue);
    expect(
      LocalAppStore.groups.value.any(
        (group) =>
            group.title == 'Mobile App Club' &&
            LocalAppStore.hasJoined(group.id),
      ),
      isTrue,
    );
  });

  testWidgets('Session calendar changes selected day and month', (
    tester,
  ) async {
    await tester.pumpWidget(const CampusLinkApp());
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'hamza@campuslink.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.calendar_month_outlined));
    await tester.pumpAndSettle();

    await tester.tap(find.text('11'));
    await tester.pumpAndSettle();
    expect(
      find.text('No study sessions planned for this day.'),
      findsOneWidget,
    );

    final tenthDay = find.byKey(const ValueKey('calendar-day-10'));
    await tester.ensureVisible(tenthDay);
    await tester.tap(tenthDay);
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('Graphs & Traversal'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, 500));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Next month'));
    await tester.pumpAndSettle();
    final nextMonth = DateTime(DateTime.now().year, DateTime.now().month + 1);
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    expect(
      find.text('${months[nextMonth.month - 1]} ${nextMonth.year}'),
      findsOneWidget,
    );
  });

  testWidgets('Sign up page can create an account', (tester) async {
    await tester.pumpWidget(const CampusLinkApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();

    expect(find.text('Join CampusLink'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Ahmed Ali');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'ahmed@campuslink.com',
    );
    await tester.enterText(find.byType(TextFormField).at(2), '123456');
    await tester.enterText(find.byType(TextFormField).at(3), '123456');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Create account'));
    await tester.pumpAndSettle();

    expect(find.text('Hi, Ahmed'), findsOneWidget);
  });
}
