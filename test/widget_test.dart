
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travixx_aviation/app.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Travixx homepage smoke test',
      (WidgetTester tester) async {

    await tester.pumpWidget(const TravixxApp());

    expect(find.text('TravixX Aviation'), findsOneWidget);

    expect(find.text('Welcome To TravixX'), findsOneWidget);

    expect(find.text('Explore Jobs'), findsOneWidget);

    expect(find.text('Register Now'), findsOneWidget);

    expect(find.byType(TextField), findsNWidgets(2));

    expect(find.byType(Card), findsOneWidget);
  });
}
