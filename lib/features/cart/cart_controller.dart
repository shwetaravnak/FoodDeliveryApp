import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:foodapp/data/models.dart';

class CartController extends ChangeNotifier {
  CartController({required this.catalog});

  final FoodCatalog catalog;
  final Map<String, CartEntry> _entries = {};

  List<CartEntry> get entries => _entries.values.toList(growable: false);

  int quantityFor(String itemId) => _entries[itemId]?.quantity ?? 0;

  int get itemCount {
    return _entries.values.fold<int>(
      0,
      (sum, entry) => sum + entry.quantity,
    );
  }

  double get subtotal {
    return _entries.values.fold<double>(
      0,
      (sum, entry) => sum + (entry.item.price * entry.quantity),
    );
  }

  double get deliveryFee => _entries.isEmpty ? 0 : 3.99;

  double get total => subtotal + deliveryFee;

  bool get isEmpty => _entries.isEmpty;

  void addItem(FoodItem item) {
    final existing = _entries[item.id];
    _entries[item.id] = CartEntry(
      item: item,
      quantity: (existing?.quantity ?? 0) + 1,
    );
    notifyListeners();
  }

  void increase(FoodItem item) {
    addItem(item);
  }

  void decrease(FoodItem item) {
    final existing = _entries[item.id];
    if (existing == null) {
      return;
    }

    if (existing.quantity == 1) {
      _entries.remove(item.id);
    } else {
      _entries[item.id] = existing.copyWith(quantity: existing.quantity - 1);
    }
    notifyListeners();
  }

  void clear() {
    _entries.clear();
    notifyListeners();
  }

  OrderReceipt checkout() {
    final orderedItems = entries
        .map(
          (entry) => OrderLineItem(
            name: entry.item.name,
            quantity: entry.quantity,
            lineTotal: entry.item.price * entry.quantity,
          ),
        )
        .toList(growable: false);
    final receipt = OrderReceipt(
      orderNumber: '#FD${1000 + Random().nextInt(9000)}',
      itemCount: itemCount,
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      total: total,
      eta: '25-30 min',
      placedAt: DateTime.now(),
      items: orderedItems,
    );
    clear();
    return receipt;
  }
}
