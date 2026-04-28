import 'package:foodapp/data/mock_data.dart';
import 'package:foodapp/features/cart/cart_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('mock catalog exposes categories and menu items', () {
    final catalog = MockCatalogRepository().loadCatalog();

    expect(catalog.categories, isNotEmpty);
    expect(catalog.items.length, greaterThanOrEqualTo(8));
    expect(catalog.itemsForCategory('pizza'), isNotEmpty);
  });

  test('cart controller calculates totals and clears on checkout', () {
    final catalog = MockCatalogRepository().loadCatalog();
    final controller = CartController(catalog: catalog);
    final item = catalog.items.first;

    controller.addItem(item);
    controller.addItem(item);

    expect(controller.itemCount, 2);
    expect(controller.subtotal, item.price * 2);
    expect(controller.deliveryFee, 3.99);

    final receipt = controller.checkout();

    expect(receipt.itemCount, 2);
    expect(receipt.subtotal, item.price * 2);
    expect(receipt.total, (item.price * 2) + 3.99);
    expect(controller.isEmpty, isTrue);
  });
}
