import 'package:ek_shathe_mobile/features/auth/presentation/widgets/otp_code_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shows typed digits in boxes and fires onCompleted once full', (
    tester,
  ) async {
    final controller = TextEditingController();
    String? completed;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (_, _) => MaterialApp(
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: OtpCodeField(
                controller: controller,
                onCompleted: (code) => completed = code,
              ),
            ),
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), '12a34');
    await tester.pump();
    expect(controller.text, '1234'); // non-digits filtered
    expect(find.text('3'), findsOneWidget);
    expect(completed, isNull);

    await tester.enterText(find.byType(TextField), '1234567');
    await tester.pump();
    expect(controller.text, '123456'); // capped at 6
    expect(completed, '123456');
  });
}
