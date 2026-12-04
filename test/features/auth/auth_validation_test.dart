import 'package:clean_ops/features/auth/presentation/validation/auth_validators.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AuthValidators', () {
    test('rejects empty fields and malformed email addresses', () {
      expect(AuthValidators.notEmpty('  '), isNotNull);
      expect(AuthValidators.email('not-an-email'), isNotNull);
      expect(AuthValidators.email('person@example.com'), isNull);
    });

    test('validates phone and password requirements', () {
      expect(AuthValidators.phone('123'), isNotNull);
      expect(AuthValidators.phone('+201001234567'), isNull);
      expect(AuthValidators.password('abc123'), isNotNull);
      expect(AuthValidators.password('abcdefgh'), isNotNull);
      expect(AuthValidators.password('cleanops123'), isNull);
    });

    test(
      'checks password confirmation and reports corrected values as valid',
      () {
        expect(AuthValidators.matchesPassword('', 'cleanops123'), isNotNull);
        expect(
          AuthValidators.matchesPassword('different123', 'cleanops123'),
          isNotNull,
        );
        expect(
          AuthValidators.matchesPassword('cleanops123', 'cleanops123'),
          isNull,
        );
      },
    );
  });

  testWidgets('field error is visible and clears after correction', (
    tester,
  ) async {
    final formKey = GlobalKey<FormState>();
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Form(
            key: formKey,
            child: AuthFormField(
              hint: 'Email',
              iconAsset: 'icon_mail.svg',
              controller: controller,
              keyboardType: TextInputType.emailAddress,
              validator: AuthValidators.email,
            ),
          ),
        ),
      ),
    );

    expect(formKey.currentState!.validate(), isFalse);
    await tester.pumpAndSettle();
    expect(find.text('Please enter your email address.'), findsOneWidget);

    final input = tester.widget<InputDecorator>(find.byType(InputDecorator));
    expect(input.decoration.errorBorder, isA<OutlineInputBorder>());
    expect(
      (input.decoration.errorBorder! as OutlineInputBorder).borderSide.color,
      const Color(0xFFE45151),
    );

    await tester.enterText(find.byType(TextFormField), 'user@example.com');
    await tester.pumpAndSettle();
    expect(find.text('Please enter your email address.'), findsNothing);
    expect(formKey.currentState!.validate(), isTrue);
  });
}
