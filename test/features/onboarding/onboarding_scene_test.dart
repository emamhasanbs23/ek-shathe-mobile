import 'package:ek_shathe_mobile/features/onboarding/presentation/widgets/onboarding_parts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('photo stops a little below the top of the card', (tester) async {
    tester.view
      ..physicalSize = const Size(400, 800)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(400, 800),
        builder: (_, _) => const MaterialApp(
          home: Scaffold(
            body: OnboardingScene(
              url: 'http://localhost/none.jpg',
              tint: Colors.blue,
              card: ColoredBox(
                color: Colors.black,
                child: SizedBox(height: 300, width: double.infinity),
              ),
            ),
          ),
        ),
      ),
    );

    final photo = tester.getRect(find.byType(OnboardingPhoto));
    final card = tester.getRect(find.byType(SizedBox).last);

    // Not full screen: shorter than the page, but starts at the very top.
    expect(photo.top, 0);
    expect(photo.height, lessThan(800));
    // Ends below the top of the card (so its rounded corners sit on the
    // photo), yet well above the bottom of the screen.
    expect(card.top, 500);
    expect(photo.bottom, greaterThan(card.top));
    expect(photo.bottom - card.top, OnboardingScene.photoOverlap);
    expect(photo.bottom, lessThan(800));
  });
}
