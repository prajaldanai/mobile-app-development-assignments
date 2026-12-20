import 'package:classwork3/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Five tabs, calculations, students and delete',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Home is the default tab and its body is empty
    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.byType(TextFormField), findsNothing);
    expect(find.byType(ElevatedButton), findsNothing);
    expect(find.byType(ListTile), findsNothing);

    // Circle (radius 2 -> 12.566...)
    await tester.tap(find.text('Circle'));
    await tester.pump();
    await tester.enterText(find.byType(TextFormField).first, '2');
    await tester.tap(find.text('Calculate Area'));
    await tester.pump();
    expect(find.textContaining('12.56637'), findsOneWidget);

    // Interest (1000 * 10 * 2 / 100 = 200)
    await tester.tap(find.text('Interest'));
    await tester.pump();
    final interestFields = find.byType(TextFormField);
    await tester.enterText(interestFields.at(0), '1000');
    await tester.enterText(interestFields.at(1), '10');
    await tester.enterText(interestFields.at(2), '2');
    await tester.tap(find.text('Calculate Simple Interest'));
    await tester.pump();
    expect(find.text('Simple Interest : 200.0'), findsOneWidget);

    // Arithmetic
    await tester.tap(find.text('Arithmetic'));
    await tester.pump();
    final arithmeticFields = find.byType(TextFormField);
    await tester.enterText(arithmeticFields.at(0), '8');
    await tester.enterText(arithmeticFields.at(1), '0');
    await tester.tap(find.text('Divide'));
    await tester.pump();
    expect(find.text('Cannot divide by zero'), findsOneWidget);
    await tester.tap(find.text('Add'));
    await tester.pump();
    expect(find.text('Result : 8.0'), findsOneWidget);

    // Students: add two students
    Future<void> addStudent(String fname, String lname, String city) async {
      await tester.tap(find.text('Students'));
      await tester.pump();
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), fname);
      await tester.enterText(fields.at(1), lname);
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text(city).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add Student'));
      await tester.pump();
    }

    await addStudent('Ram', 'Sharma', 'Pokhara');
    await addStudent('Sita', 'Thapa', 'Chitwan');

    // Both appear on Home, and the Students tab shows no list
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Ram Sharma'), findsOneWidget);
    expect(find.text('Sita Thapa'), findsOneWidget);
    expect(find.byType(TextFormField), findsNothing);

    // Students stay after switching tabs
    await tester.tap(find.text('Circle'));
    await tester.pump();
    await tester.tap(find.text('Home'));
    await tester.pump();
    expect(find.text('Ram Sharma'), findsOneWidget);

    // Cancel keeps both students
    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pumpAndSettle();
    expect(find.text('Delete Student'), findsOneWidget);
    expect(find.text('Are you sure you want to delete this student?'),
        findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Ram Sharma'), findsOneWidget);
    expect(find.text('Sita Thapa'), findsOneWidget);

    // Delete removes only the selected student (Ram)
    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Ram Sharma'), findsNothing);
    expect(find.text('Sita Thapa'), findsOneWidget);

    // Delete the last one: body is empty again
    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsNothing);
  });
}
