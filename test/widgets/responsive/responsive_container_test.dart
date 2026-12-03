
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travixx_aviation/widgets/responsive/responsive_container.dart';

void main() {
  final testCases = <double, double>{
    390: 358,
    768: 720,
    1024: 960,
    1440: 1136,
    1920: 1136,
  };

  for (final entry in testCases.entries) {
    testWidgets(
      'Verify content width at ${entry.key}px',
      (WidgetTester tester) async {
        await tester.binding.setSurfaceSize(
          Size(entry.key, 800),
        );

        addTearDown(() async {
          await tester.binding.setSurfaceSize(null);
        });

        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: ResponsiveContainer(
                child: SizedBox(
                  key: Key('test-content'),
                  width: double.infinity,
                  height: 200,
                ),
              ),
            ),
          ),
        );

        final contentSize = tester.getSize(
          find.byKey(const Key('test-content')),
        );

        expect(contentSize.width, entry.value);
      },
    );
  }
}
