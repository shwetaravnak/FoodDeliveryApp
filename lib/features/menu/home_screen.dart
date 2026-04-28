import 'package:flutter/material.dart';
import 'package:foodapp/data/models.dart';
import 'package:foodapp/features/cart/cart_controller.dart';
import 'package:foodapp/features/cart/cart_screen.dart';
import 'package:foodapp/features/menu/item_detail_screen.dart';
import 'package:foodapp/features/orders/order_history_controller.dart';
import 'package:foodapp/features/orders/order_history_screen.dart';
import 'package:foodapp/shared/formatters.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.catalog,
    required this.cartController,
    required this.orderHistoryController,
  });

  final FoodCatalog catalog;
  final CartController cartController;
  final OrderHistoryController orderHistoryController;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late String selectedCategoryId;
  String query = '';

  @override
  void initState() {
    super.initState();
    selectedCategoryId = widget.catalog.categories.first.id;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final featuredItems = _filteredItems();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Foodie Express'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => OrderHistoryScreen(
                    orderHistoryController: widget.orderHistoryController,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.receipt_long_outlined),
            tooltip: 'Order history',
          ),
          AnimatedBuilder(
            animation: widget.cartController,
            builder: (context, _) {
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Badge(
                  isLabelVisible: widget.cartController.itemCount > 0,
                  label: Text('${widget.cartController.itemCount}'),
                  child: IconButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => CartScreen(
                            cartController: widget.cartController,
                            orderHistoryController: widget.orderHistoryController,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_bag_outlined),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 900;

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HeroBanner(
                    onViewCart: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => CartScreen(
                            cartController: widget.cartController,
                            orderHistoryController: widget.orderHistoryController,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    onChanged: (value) => setState(() => query = value),
                    decoration: const InputDecoration(
                      hintText: 'Search for pizza, dessert, or drinks',
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 52,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.catalog.categories.length,
                      separatorBuilder: (_, index) =>
                          const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final category = widget.catalog.categories[index];
                        final selected = category.id == selectedCategoryId;
                        return ChoiceChip(
                          selected: selected,
                          onSelected: (_) {
                            setState(() => selectedCategoryId = category.id);
                          },
                          label: Text('${category.icon} ${category.name}'),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Popular this week',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Fast delivery, warm meals, and handpicked customer favorites.',
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 18),
                  if (isWide)
                    Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: featuredItems.map((item) {
                        return SizedBox(
                          width: (constraints.maxWidth - 56) / 2,
                          child: _FoodCard(
                            item: item,
                            quantity: widget.cartController.quantityFor(item.id),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => ItemDetailScreen(
                                    item: item,
                                    cartController: widget.cartController,
                                  ),
                                ),
                              );
                            },
                            onAdd: () => widget.cartController.addItem(item),
                          ),
                        );
                      }).toList(),
                    )
                  else
                    Column(
                      children: [
                        for (final item in featuredItems) ...[
                          _FoodCard(
                            item: item,
                            quantity: widget.cartController.quantityFor(item.id),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => ItemDetailScreen(
                                    item: item,
                                    cartController: widget.cartController,
                                  ),
                                ),
                              );
                            },
                            onAdd: () => widget.cartController.addItem(item),
                          ),
                          const SizedBox(height: 16),
                        ],
                      ],
                    ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: AnimatedBuilder(
        animation: widget.cartController,
        builder: (context, _) {
          if (widget.cartController.isEmpty) {
            return const SizedBox.shrink();
          }

          return SafeArea(
            minimum: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CartScreen(
                      cartController: widget.cartController,
                      orderHistoryController: widget.orderHistoryController,
                    ),
                  ),
                );
              },
              child: Text(
                'View cart • ${widget.cartController.itemCount} items • ${formatPrice(widget.cartController.total)}',
              ),
            ),
          );
        },
      ),
    );
  }

  List<FoodItem> _filteredItems() {
    final baseItems = widget.catalog.itemsForCategory(selectedCategoryId);
    if (query.trim().isEmpty) {
      return baseItems;
    }

    final normalized = query.trim().toLowerCase();
    return baseItems.where((item) {
      return item.name.toLowerCase().contains(normalized) ||
          item.description.toLowerCase().contains(normalized) ||
          item.tags.any((tag) => tag.toLowerCase().contains(normalized));
    }).toList();
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.onViewCart});

  final VoidCallback onViewCart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Fresh meals delivered to your door',
            style: theme.textTheme.headlineMedium?.copyWith(
              color: theme.colorScheme.onPrimary,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Explore curated pizzas, burgers, desserts, and drinks in a polished Flutter MVP.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onPrimary.withValues(alpha: 0.9),
                    ),
          ),
          const SizedBox(height: 18),
          FilledButton.tonal(
            onPressed: onViewCart,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: theme.colorScheme.primary,
            ),
            child: const Text('Jump to cart'),
          ),
        ],
      ),
    );
  }
}

class _FoodCard extends StatelessWidget {
  const _FoodCard({
    required this.item,
    required this.quantity,
    required this.onTap,
    required this.onAdd,
  });

  final FoodItem item;
  final int quantity;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
              mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.network(
                      item.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.fastfood_rounded,
                          color: theme.colorScheme.onPrimaryContainer,
                        );
                      },
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      item.highlight,
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                item.name,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.description,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _MetaPill(icon: Icons.star, label: '${item.rating}'),
                  _MetaPill(icon: Icons.schedule, label: item.prepTime),
                  if (quantity > 0)
                    _MetaPill(
                      icon: Icons.shopping_bag_outlined,
                      label: '$quantity in cart',
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    formatPrice(item.price),
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: onAdd,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(0, 48),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                    ),
                    child: const Text('Add'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14),
          const SizedBox(width: 6),
          Text(label),
        ],
      ),
    );
  }
}
