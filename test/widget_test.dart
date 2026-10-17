import 'package:flutter_test/flutter_test.dart';
import 'package:lifecycle_tracker/main.dart';

void main() {
  testWidgets('Lifecycle App loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const LifecycleApp());
    expect(find.text('Android Lifecycle Tracker'), findsOneWidget);
  });
}
