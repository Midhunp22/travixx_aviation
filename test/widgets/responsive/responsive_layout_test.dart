
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travixx_aviation/widgets/responsive/responsive_layout.dart';

void main() {
  final testCases = <double, String>{
    320: 'Mobile',
    599: 'Mobile',
    600: 'Tablet',
    601: 'Tablet',
    1023: 'Tablet',
    1024: 'Desktop',
    1025: 'Desktop',
    1920: 'Desktop',
  };

  for (final entry in testCases.entries) {
    testWidgets(
      'Width ${entry.key} displays ${entry.value} layout',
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
              body: ResponsiveLayout(
                mobile: Text('Mobile'),
                tablet: Text('Tablet'),
                desktop: Text('Desktop'),
              ),
            ),
          ),
        );

        expect(
          find.text(entry.value),
          findsOneWidget,
        );
      },
    );
  }
}
