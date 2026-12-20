import 'package:ek_shathe_mobile/features/trips/domain/entities/trip_filter.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_search_field.dart';
import 'package:ek_shathe_mobile/l10n/generated/app_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('TripFilter', () {
    test('is inactive when empty or whitespace only', () {
      expect(TripFilter.empty.isActive, isFalse);
      expect(const TripFilter(query: '   ').isActive, isFalse);
    });

    test('is active with a keyword or a range', () {
      expect(const TripFilter(query: 'bali').isActive, isTrue);
      final range = (start: DateTime(2027), end: DateTime(2027, 1, 5));
      expect(TripFilter.empty.withRange(range).isActive, isTrue);
    });

    test('compares by trimmed query and range', () {
      expect(
        const TripFilter(query: ' bali '),
        const TripFilter(query: 'bali'),
      );
      expect(
        const TripFilter(query: 'bali'),
        isNot(const TripFilter(query: 'goa')),
      );
    });
  });

  group('TripSearchField', () {
    Future<void> pump(WidgetTester tester, ValueChanged<String> onChanged) {
      return tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(390, 844),
          builder: (context, _) => MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: TripSearchField(hintText: 'Search', onChanged: onChanged),
            ),
          ),
        ),
      );
    }

    testWidgets('debounces typing into a single callback', (tester) async {
      final calls = <String>[];
      await pump(tester, calls.add);

      await tester.enterText(find.byType(TextField), 'b');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.enterText(find.byType(TextField), 'bali');
      await tester.pump(const Duration(milliseconds: 300));
      expect(calls, isEmpty);

      await tester.pump(const Duration(milliseconds: 200));
      expect(calls, ['bali']);
    });

    testWidgets('clear button reports an empty query immediately', (
      tester,
    ) async {
      final calls = <String>[];
      await pump(tester, calls.add);

      await tester.enterText(find.byType(TextField), 'bali');
      await tester.pump();
      await tester.tap(find.byIcon(Icons.close));
      await tester.pump();

      expect(calls, ['']);
      expect(find.byIcon(Icons.close), findsNothing);
    });
  });
}
