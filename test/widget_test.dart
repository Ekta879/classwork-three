import 'package:classwork_three/app.dart';
import 'package:classwork_three/models/simple_interest_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('simple interest uses percentage rate', () {
    final interest = SimpleInterest(principal: 1000, rate: 5, time: 2);

    expect(interest.calculate(), 100);
  });

  testWidgets('dashboard opens each requested page', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Dashboard 3'), findsOneWidget);
    expect(find.text('Area of Circle'), findsOneWidget);

    await tester.tap(find.text('SIP'));
    await tester.pumpAndSettle();
    expect(find.text('Simple Interest Calculator'), findsOneWidget);

    await tester.tap(find.text('AP'));
    await tester.pumpAndSettle();
    expect(find.text('Enter First number'), findsOneWidget);

    await tester.tap(find.text('Students'));
    await tester.pumpAndSettle();
    expect(find.text('Student Details'), findsOneWidget);
  });

  testWidgets('student form explains required fields', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Students'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add Student'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter a first name'), findsOneWidget);
    expect(find.text('Please enter a last name'), findsOneWidget);
    expect(find.text('Please select a city'), findsOneWidget);
  });
}
