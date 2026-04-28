import 'package:flutter/material.dart';
import 'package:foodapp/features/cart/cart_controller.dart';
import 'package:foodapp/features/orders/order_history_controller.dart';
import 'package:foodapp/features/orders/order_success_screen.dart';
import 'package:foodapp/shared/formatters.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({
    super.key,
    required this.cartController,
    required this.orderHistoryController,
  });

  final CartController cartController;
  final OrderHistoryController orderHistoryController;

  @override
  Widget build(BuildContext context) {
    final entries = cartController.entries;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Deliver to',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text('VCET, Vasai Road'),
                    const SizedBox(height: 20),
                    Text(
                      'Payment',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text('Visa ending in 2048'),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Order summary',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  itemCount: entries.length,
                  separatorBuilder: (_, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final entry = entries[index];
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${entry.quantity} x ${entry.item.name}',
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          Text(
                            formatPrice(entry.item.price * entry.quantity),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    _CheckoutRow(
                      label: 'Items',
                      value: '${cartController.itemCount}',
                    ),
                    const SizedBox(height: 8),
                    _CheckoutRow(
                      label: 'Subtotal',
                      value: formatPrice(cartController.subtotal),
                    ),
                    const SizedBox(height: 8),
                    _CheckoutRow(
                      label: 'Delivery',
                      value: formatPrice(cartController.deliveryFee),
                    ),
                    const Divider(height: 24),
                    _CheckoutRow(
                      label: 'Pay now',
                      value: formatPrice(cartController.total),
                      emphasize: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  final receipt = cartController.checkout();
                  await orderHistoryController.addOrder(receipt);
                  if (!context.mounted) {
                    return;
                  }
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute<void>(
                      builder: (_) => OrderSuccessScreen(receipt: receipt),
                    ),
                    (route) => route.isFirst,
                  );
                },
                child: const Text('Place mock order'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CheckoutRow extends StatelessWidget {
  const _CheckoutRow({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final style = emphasize
        ? Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            )
        : Theme.of(context).textTheme.bodyLarge;

    return Row(
      children: [
        Text(label, style: style),
        const Spacer(),
        Text(value, style: style),
      ],
    );
  }
}
