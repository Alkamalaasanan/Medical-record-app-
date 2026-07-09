import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medical_records/app/app.dart';
import 'package:medical_records/app/dependencies.dart';
import 'package:medical_records/app/flavors.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await configureDependencies();
  });

  /// Pumps the app and waits (without pumpAndSettle, which would hang on the
  /// indeterminate loading spinner) until [finder] is present or the budget
  /// is exhausted.
  Future<void> pumpUntil(
    WidgetTester tester,
    Finder finder, {
    int ticks = 50,
  }) async {
    for (var i = 0; i < ticks && tester.widgetList(finder).isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('Home page renders with empty state when no records exist',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MedicalRecordsApp(flavor: Flavor.dev));
    await pumpUntil(tester, find.textContaining('No records yet'));

    expect(find.text('Medical Records'), findsOneWidget);
    expect(find.textContaining('No records yet'), findsOneWidget);
  });

  testWidgets('User can add a record through the form screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MedicalRecordsApp(flavor: Flavor.dev));
    await pumpUntil(tester, find.textContaining('No records yet'));

    // Open the add form.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('Add Record'), findsOneWidget);

    // Fill in the title and save.
    await tester.enterText(
      find.byType(TextField).at(0),
      'Blood Test ABC',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, 'Save'));

    // Return to the home list, which should now show the new record.
    await pumpUntil(tester, find.text('Blood Test ABC'));
    expect(find.text('Blood Test ABC'), findsOneWidget);
  });
}
