import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_app/main.dart';

void main() {
  testWidgets('App should display welcome screen', (WidgetTester tester) async {
    await tester.pumpWidget(const RecipeApp());
    
    // Verify welcome screen elements
    expect(find.text('WELCOME'), findsOneWidget);
    expect(find.text('INDONESIA'), findsOneWidget);
    expect(find.text('Mulai Memasak'), findsOneWidget);
  });
}