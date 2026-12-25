import 'package:flutter_test/flutter_test.dart';
import 'package:uniqlo_app/Model/product.dart';
import 'package:uniqlo_app/main.dart';

void main() {
  testWidgets('Uniqlo list displays title and 20 sample products', (
    WidgetTester tester,
  ) async {
    expect(Product.samples.length, 20);

    await tester.pumpWidget(const UniqloApp());

    expect(find.text('UNIQLO'), findsOneWidget);
    expect(find.text('Denim Capri Pants (Length 54 cm*)'), findsOneWidget);
    expect(find.text('THB 1,290'), findsWidgets);
  });
}
