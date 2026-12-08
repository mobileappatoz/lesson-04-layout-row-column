import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lesson_04_layout_row_column/main.dart';
import 'package:lesson_04_layout_row_column/widgets/product_card.dart';

void main() {
  testWidgets('the layout page renders the product card without overflow',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(ProductCard), findsOneWidget);
    expect(find.text('Arabic coffee'), findsOneWidget);
    expect(find.text('45 EGP'), findsOneWidget);
    expect(find.byType(Expanded), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the offer row splits the width between its children',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final row = tester.widget<Row>(find.byKey(const Key('offer-row')));
    expect(row.children.length, 4);
    expect(row.children.every((child) => child is Expanded), isTrue);
  });
}
