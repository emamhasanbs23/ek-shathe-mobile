import 'package:ek_shathe_mobile/core/widgets/sliver_fill_center.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('centres the child in the visible space and does not scroll', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    const header = 200.0;
    const reserve = 100.0; // bottom nav + gap the page adds after content
    final controller = ScrollController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: CustomScrollView(
          controller: controller,
          slivers: const [
            SliverToBoxAdapter(child: SizedBox(height: header)),
            SliverFillCenter(
              bottomReserve: reserve,
              child: SizedBox(key: Key('state'), width: 50, height: 60),
            ),
            SliverToBoxAdapter(child: SizedBox(height: reserve)),
          ],
        ),
      ),
    );

    // Middle of the space between the header and the bottom spacer.
    final center = tester.getCenter(find.byKey(const Key('state')));
    expect(center.dy, (header + (800 - reserve)) / 2);
    expect(controller.position.maxScrollExtent, 0);
  });
}
