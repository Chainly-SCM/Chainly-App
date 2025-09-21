import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chainly/feature/Scanner/presentation/widgets/notes_field.dart';

void main() {
  group('NotesField Widget Tests', () {
    testWidgets('should display hint text', (WidgetTester tester) async {
      // Arrange
      String receivedValue = '';

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NotesField(onChanged: (value) => receivedValue = value),
          ),
        ),
      );

      // Assert
      expect(find.text('Any notes?'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
    });

    testWidgets('should call onChanged when text is entered', (
      WidgetTester tester,
    ) async {
      // Arrange
      String receivedValue = '';

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NotesField(onChanged: (value) => receivedValue = value),
          ),
        ),
      );

      // Act
      await tester.enterText(find.byType(TextField), 'Test note');

      // Assert
      expect(receivedValue, equals('Test note'));
    });

    testWidgets('should handle empty text input', (WidgetTester tester) async {
      // Arrange
      String receivedValue = 'initial';

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NotesField(onChanged: (value) => receivedValue = value),
          ),
        ),
      );

      // Act
      await tester.enterText(find.byType(TextField), '');

      // Assert
      expect(receivedValue, equals(''));
    });

    testWidgets('should have correct decoration', (WidgetTester tester) async {
      // Arrange & Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: NotesField(onChanged: (value) {})),
        ),
      );

      final textField = tester.widget<TextField>(find.byType(TextField));

      // Assert
      expect(textField.decoration?.hintText, equals('Any notes?'));
      expect(textField.decoration?.prefixIcon, isNotNull);
      expect(textField.decoration?.border, isA<OutlineInputBorder>());
    });

    testWidgets('should update text on multiple changes', (
      WidgetTester tester,
    ) async {
      // Arrange
      List<String> receivedValues = [];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NotesField(onChanged: (value) => receivedValues.add(value)),
          ),
        ),
      );

      // Act
      await tester.enterText(find.byType(TextField), 'First note');
      await tester.enterText(find.byType(TextField), 'Second note');
      await tester.enterText(find.byType(TextField), 'Final note');

      // Assert
      expect(receivedValues, contains('First note'));
      expect(receivedValues, contains('Second note'));
      expect(receivedValues, contains('Final note'));
      expect(receivedValues.length, equals(3));
    });
  });
}
