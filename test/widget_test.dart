import 'package:flutter_test/flutter_test.dart';
import 'package:fowlgene/data/app_state.dart';
import 'package:fowlgene/main.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('FowlGen opens its dashboard and main navigation', (
    tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => FarmState(),
        child: const FowlGenApp(),
      ),
    );

    expect(find.text('Your Farm Records, Digitized.'), findsOneWidget);
    expect(find.text('Total birds  0'), findsOneWidget);
    expect(find.text('Birds'), findsOneWidget);
    expect(find.text('Pedigree'), findsWidgets);

    await tester.tap(find.text('Birds').last);
    await tester.pumpAndSettle();
    expect(find.text('Search birds'), findsOneWidget);

    await tester.tap(find.text('Add').last);
    await tester.pumpAndSettle();
    expect(find.text('Add record'), findsOneWidget);
    await tester.tap(find.text('Add bird'));
    await tester.pumpAndSettle();
    expect(find.text('Bird ID'), findsOneWidget);
    expect(find.text('Choose photo'), findsOneWidget);
  });
}
