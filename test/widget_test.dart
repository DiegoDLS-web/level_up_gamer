// test/widget_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:level_up_gamer/main.dart'; 

void main() {
  testWidgets('App opens and lands on Registration Screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Usamos LevelUpGamerApp en lugar de MyApp
    await tester.pumpWidget(const LevelUpGamerApp()); 

    // Verify that the initial registration screen is displayed
    expect(find.text('REGISTRO LEVEL-UP'), findsOneWidget); 
  });
}