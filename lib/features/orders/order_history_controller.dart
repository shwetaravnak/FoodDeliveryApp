import 'package:flutter/foundation.dart';
import 'package:foodapp/data/models.dart';
import 'package:foodapp/data/order_history_repository.dart';

class OrderHistoryController extends ChangeNotifier {
  OrderHistoryController({required OrderHistoryRepository repository})
      : _repository = repository;

  final OrderHistoryRepository _repository;
  final List<OrderReceipt> _orders = [];

  List<OrderReceipt> get orders => List.unmodifiable(_orders);

  bool get isEmpty => _orders.isEmpty;

  Future<void> loadOrders() async {
    final loadedOrders = await _repository.loadOrders();
    _orders
      ..clear()
      ..addAll(loadedOrders);
    notifyListeners();
  }

  Future<void> addOrder(OrderReceipt order) async {
    _orders.insert(0, order);
    await _repository.saveOrders(_orders);
    notifyListeners();
  }
}
