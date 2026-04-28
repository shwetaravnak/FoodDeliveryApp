class FoodCatalog {
  const FoodCatalog({
    required this.categories,
    required this.items,
  });

  final List<FoodCategory> categories;
  final List<FoodItem> items;

  List<FoodItem> itemsForCategory(String categoryId) {
    return items.where((item) => item.categoryId == categoryId).toList();
  }
}

class FoodCategory {
  const FoodCategory({
    required this.id,
    required this.name,
    required this.icon,
  });

  final String id;
  final String name;
  final String icon;
}

class FoodItem {
  const FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.categoryId,
    required this.price,
    required this.rating,
    required this.prepTime,
    required this.calories,
    required this.tags,
    required this.highlight,
    required this.imageLabel,
  });

  final String id;
  final String name;
  final String description;
  final String categoryId;
  final double price;
  final double rating;
  final String prepTime;
  final int calories;
  final List<String> tags;
  final String highlight;
  final String imageLabel;
}

class CartEntry {
  const CartEntry({
    required this.item,
    required this.quantity,
  });

  final FoodItem item;
  final int quantity;

  CartEntry copyWith({
    FoodItem? item,
    int? quantity,
  }) {
    return CartEntry(
      item: item ?? this.item,
      quantity: quantity ?? this.quantity,
    );
  }
}

class OrderReceipt {
  const OrderReceipt({
    required this.orderNumber,
    required this.itemCount,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.eta,
    required this.placedAt,
    required this.items,
  });

  final String orderNumber;
  final int itemCount;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final String eta;
  final DateTime placedAt;
  final List<OrderLineItem> items;

  Map<String, dynamic> toJson() {
    return {
      'orderNumber': orderNumber,
      'itemCount': itemCount,
      'subtotal': subtotal,
      'deliveryFee': deliveryFee,
      'total': total,
      'eta': eta,
      'placedAt': placedAt.toIso8601String(),
      'items': items.map((item) => item.toJson()).toList(),
    };
  }

  factory OrderReceipt.fromJson(Map<String, dynamic> json) {
    return OrderReceipt(
      orderNumber: json['orderNumber'] as String,
      itemCount: json['itemCount'] as int,
      subtotal: (json['subtotal'] as num).toDouble(),
      deliveryFee: (json['deliveryFee'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      eta: json['eta'] as String,
      placedAt: DateTime.parse(json['placedAt'] as String),
      items: (json['items'] as List<dynamic>)
          .map(
            (item) => OrderLineItem.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
    );
  }
}

class OrderLineItem {
  const OrderLineItem({
    required this.name,
    required this.quantity,
    required this.lineTotal,
  });

  final String name;
  final int quantity;
  final double lineTotal;

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'quantity': quantity,
      'lineTotal': lineTotal,
    };
  }

  factory OrderLineItem.fromJson(Map<String, dynamic> json) {
    return OrderLineItem(
      name: json['name'] as String,
      quantity: json['quantity'] as int,
      lineTotal: (json['lineTotal'] as num).toDouble(),
    );
  }
}
