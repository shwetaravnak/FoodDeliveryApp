import 'package:flutter/material.dart';
import 'package:foodapp/app/theme.dart';
import 'package:foodapp/data/mock_data.dart';
import 'package:foodapp/data/order_history_repository.dart';
import 'package:foodapp/features/cart/cart_controller.dart';
import 'package:foodapp/features/menu/home_screen.dart';
import 'package:foodapp/features/orders/order_history_controller.dart';

class FoodOrderingApp extends StatefulWidget {
  const FoodOrderingApp({super.key});

  @override
  State<FoodOrderingApp> createState() => _FoodOrderingAppState();
}

class _FoodOrderingAppState extends State<FoodOrderingApp> {
  late final CartController cartController;
  late final OrderHistoryController orderHistoryController;
  late final Future<void> startup;

  @override
  void initState() {
    super.initState();
    cartController = CartController(
      catalog: MockCatalogRepository().loadCatalog(),
    );
    orderHistoryController = OrderHistoryController(
      repository: OrderHistoryRepository(),
    );
    startup = orderHistoryController.loadOrders();
  }

  @override
  void dispose() {
    cartController.dispose();
    orderHistoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foodie Express',
      debugShowCheckedModeBanner: false,
      theme: buildFoodOrderingTheme(),
      home: FutureBuilder<void>(
        future: startup,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          return HomeScreen(
            catalog: cartController.catalog,
            cartController: cartController,
            orderHistoryController: orderHistoryController,
          );
        },
      ),
    );
  }
}
