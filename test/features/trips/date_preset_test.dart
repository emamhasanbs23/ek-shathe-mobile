import 'package:ek_shathe_mobile/features/trips/presentation/widgets/discover_filter_bar.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DatePreset.nextMonth', () {
    test('covers the whole following month', () {
      final range = DatePreset.nextMonth.rangeFrom(DateTime(2026, 2, 14));
      expect(range.start, DateTime(2026, 3));
      expect(range.end, DateTime(2026, 3, 31));
    });

    test('rolls over into January of the next year', () {
      final range = DatePreset.nextMonth.rangeFrom(DateTime(2026, 12, 22));
      expect(range.start, DateTime(2027));
      expect(range.end, DateTime(2027, 1, 31));
    });

    test('handles a leap-year February', () {
      final range = DatePreset.nextMonth.rangeFrom(DateTime(2028, 1, 31));
      expect(range.start, DateTime(2028, 2));
      expect(range.end, DateTime(2028, 2, 29));
    });
  });
}
