import 'dart:convert';

import 'package:foodapp/data/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OrderHistoryRepository {
  static const _storageKey = 'order_history';

  Future<List<OrderReceipt>> loadOrders() async {
    final preferences = await SharedPreferences.getInstance();
    final rawOrders = preferences.getStringList(_storageKey) ?? <String>[];

    return rawOrders
        .map(
          (entry) => OrderReceipt.fromJson(
            jsonDecode(entry) as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  Future<void> saveOrders(List<OrderReceipt> orders) async {
    final preferences = await SharedPreferences.getInstance();
    final encodedOrders = orders
        .map((order) => jsonEncode(order.toJson()))
        .toList(growable: false);
    await preferences.setStringList(_storageKey, encodedOrders);
  }
}
