import 'package:ek_shathe_mobile/core/config/flavor.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('dev flavor uses Cholo-Mile display name', () {
    final config = FlavorConfig.fromFlavor(Flavor.dev);
    expect(config.appName, 'Cholo-Mile (Dev)');
  });

  test('prod flavor uses Cholo-Mile display name', () {
    final config = FlavorConfig.fromFlavor(Flavor.prod);
    expect(config.appName, 'Cholo-Mile');
  });
}
