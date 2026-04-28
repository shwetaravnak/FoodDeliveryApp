import 'package:foodapp/data/models.dart';

abstract class CatalogRepository {
  FoodCatalog loadCatalog();
}

class MockCatalogRepository implements CatalogRepository {
  @override
  FoodCatalog loadCatalog() {
    const categories = [
      FoodCategory(id: 'pizza', name: 'Pizza', icon: 'PZ'),
      FoodCategory(id: 'burger', name: 'Burgers', icon: 'BG'),
      FoodCategory(id: 'dessert', name: 'Desserts', icon: 'DS'),
      FoodCategory(id: 'drinks', name: 'Drinks', icon: 'DK'),
    ];

    const items = [
      FoodItem(
        id: 'margherita',
        name: 'Margherita Pizza',
        description:
            'Stone-baked crust with fresh mozzarella, basil, and slow-cooked tomato sauce.',
        categoryId: 'pizza',
        price: 150,
        rating: 4.8,
        prepTime: '20-25 min',
        calories: 780,
        tags: ['Chef pick', 'Veg'],
        highlight: 'Best seller',
        imageUrl:
            'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?auto=format&fit=crop&w=900&q=80',
      ),
      FoodItem(
        id: 'pepper-burst',
        name: 'Pepper Burst Pizza',
        description:
            'Loaded with pepperoni, roasted peppers, chili flakes, and a smoky cheese blend.',
        categoryId: 'pizza',
        price: 200,
        rating: 4.7,
        prepTime: '22-28 min',
        calories: 860,
        tags: ['Spicy', 'Popular'],
        highlight: 'Extra cheesy',
        imageUrl:
            'https://images.unsplash.com/photo-1628840042765-356cda07504e?auto=format&fit=crop&w=900&q=80',
      ),
      FoodItem(
        id: 'stack-burger',
        name: 'Double Stack Burger',
        description:
            'Two grilled patties, cheddar, caramelized onions, pickles, and signature sauce.',
        categoryId: 'burger',
        price: 70,
        rating: 4.6,
        prepTime: '15-18 min',
        calories: 910,
        tags: ['Protein', 'Classic'],
        highlight: 'Juicy favorite',
        imageUrl:
            'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=900&q=80',
      ),
      FoodItem(
        id: 'crispy-burger',
        name: 'Crispy Chicken Burger',
        description:
            'Crunchy fried chicken, lettuce, ranch slaw, and toasted brioche bun.',
        categoryId: 'burger',
        price: 80,
        rating: 4.5,
        prepTime: '14-17 min',
        calories: 840,
        tags: ['Crunchy', 'Crowd favorite'],
        highlight: 'Limited combo',
        imageUrl:
            'https://images.unsplash.com/photo-1606755962773-d324e0a13086?auto=format&fit=crop&w=900&q=80',
      ),
      FoodItem(
        id: 'lava-cake',
        name: 'Chocolate Lava Cake',
        description:
            'Warm chocolate cake with gooey center, vanilla cream, and cocoa dust.',
        categoryId: 'dessert',
        price: 100,
        rating: 4.9,
        prepTime: '10-12 min',
        calories: 430,
        tags: ['Sweet', 'Warm'],
        highlight: 'Top rated',
        imageUrl:
            'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=900&q=80',
      ),
      FoodItem(
        id: 'berry-cheesecake',
        name: 'Berry Cheesecake',
        description:
            'Creamy baked cheesecake topped with blueberry compote and fresh berries.',
        categoryId: 'dessert',
        price: 75,
        rating: 4.7,
        prepTime: '8-10 min',
        calories: 390,
        tags: ['Creamy', 'Fresh'],
        highlight: 'Smooth finish',
        imageUrl:
            'https://images.unsplash.com/photo-1533134242443-d4fd215305ad?auto=format&fit=crop&w=900&q=80',
      ),
      FoodItem(
        id: 'mango-fizz',
        name: 'Mango Fizz',
        description:
            'Sparkling mango cooler with citrus ice, mint leaves, and a tropical finish.',
        categoryId: 'drinks',
        price: 50,
        rating: 4.4,
        prepTime: '5 min',
        calories: 180,
        tags: ['Cold', 'Refreshing'],
        highlight: 'Summer sip',
        imageUrl:
            'https://images.unsplash.com/photo-1623065422902-30a2d299bbe4?auto=format&fit=crop&w=900&q=80',
      ),
      FoodItem(
        id: 'cold-brew',
        name: 'Salted Cold Brew',
        description:
            'Smooth cold brew coffee topped with sweet salted foam and cocoa nibs.',
        categoryId: 'drinks',
        price: 60,
        rating: 4.6,
        prepTime: '4 min',
        calories: 150,
        tags: ['Coffee', 'Chilled'],
        highlight: 'Energy boost',
        imageUrl:
            'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=900&q=80',
      ),
    ];

    return const FoodCatalog(categories: categories, items: items);
  }
}
