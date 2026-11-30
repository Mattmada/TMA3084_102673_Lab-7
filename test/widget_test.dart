import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:servedesk_app/pages/home_page.dart';

void main() {
  testWidgets('Home page displays startup actions', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomePage()),
    );

    expect(find.text('ServeDesk'), findsOneWidget);
    expect(find.text('New User Account'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
