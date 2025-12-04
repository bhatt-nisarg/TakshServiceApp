class ThirtyMinuteItemModel {
  final int id;
  final String name;
  final String storeName;
  final double price;
  final String imagePath;
  final String etaLabel;
  final List<String> tags;

  const ThirtyMinuteItemModel({
    required this.id,
    required this.name,
    required this.storeName,
    required this.price,
    required this.imagePath,
    required this.etaLabel,
    required this.tags,
  });

  static List<ThirtyMinuteItemModel> demoItems = [
    const ThirtyMinuteItemModel(
      id: 1,
      name: 'Parisian Pastry Crate',
      storeName: 'Sunrise Oven',
      price: 18.50,
      imagePath: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=600&q=80',
      etaLabel: 'ETA 15 mins',
      tags: ['Fresh bake', 'Brunch'],
    ),
    const ThirtyMinuteItemModel(
      id: 2,
      name: 'Muscle Blaze Starter Kit',
      storeName: 'Fit Fuel Hub',
      price: 42.99,
      imagePath: 'https://m.media-amazon.com/images/I/71d4+6tTdLL._SL1500_.jpg',
      etaLabel: 'ETA 20 mins',
      tags: ['High protein', 'Combo'],
    ),
    const ThirtyMinuteItemModel(
      id: 3,
      name: 'Vine-Ripe Tomatoes (1kg)',
      storeName: 'Greenie Mart',
      price: 5.20,
      imagePath: 'https://upload.wikimedia.org/wikipedia/commons/8/89/Tomato_je.jpg',
      etaLabel: 'ETA 12 mins',
      tags: ['Farm fresh', 'Salad-ready'],
    ),
    const ThirtyMinuteItemModel(
      id: 4,
      name: 'Pasture Milk Pack (1L)',
      storeName: 'Dairy Direct',
      price: 2.95,
      imagePath: 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/57/Milk_glass_and_jug.svg/512px-Milk_glass_and_jug.svg.png',
      etaLabel: 'ETA 10 mins',
      tags: ['Breakfast', 'Daily need'],
    ),
    const ThirtyMinuteItemModel(
      id: 5,
      name: 'Fresh Chicken Breast (500g)',
      storeName: 'Meat Masters',
      price: 12.99,
      imagePath: 'https://images.unsplash.com/photo-1604503468506-a8da13d82791?auto=format&fit=crop&w=600&q=80',
      etaLabel: 'ETA 18 mins',
      tags: ['Fresh', 'Protein'],
    ),
    const ThirtyMinuteItemModel(
      id: 6,
      name: 'Organic Bananas (1kg)',
      storeName: 'Fresh Fruits Co',
      price: 3.50,
      imagePath: 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?auto=format&fit=crop&w=600&q=80',
      etaLabel: 'ETA 14 mins',
      tags: ['Organic', 'Healthy'],
    ),
    const ThirtyMinuteItemModel(
      id: 7,
      name: 'Whole Wheat Bread',
      storeName: 'Bakery Express',
      price: 4.25,
      imagePath: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=600&q=80',
      etaLabel: 'ETA 16 mins',
      tags: ['Fresh', 'Healthy'],
    ),
    const ThirtyMinuteItemModel(
      id: 8,
      name: 'Fresh Eggs (12 pcs)',
      storeName: 'Farm Fresh',
      price: 6.99,
      imagePath: 'https://images.unsplash.com/photo-1582722872445-44dc5f7e3c8f?auto=format&fit=crop&w=600&q=80',
      etaLabel: 'ETA 11 mins',
      tags: ['Farm fresh', 'Daily need'],
    ),
    const ThirtyMinuteItemModel(
      id: 9,
      name: 'Fresh Salmon Fillet (300g)',
      storeName: 'Ocean Fresh',
      price: 15.99,
      imagePath: 'https://images.unsplash.com/photo-1544943910-04c54e7fe776?auto=format&fit=crop&w=600&q=80',
      etaLabel: 'ETA 22 mins',
      tags: ['Fresh', 'Premium'],
    ),
    const ThirtyMinuteItemModel(
      id: 10,
      name: 'Mixed Vegetables Pack',
      storeName: 'Greenie Mart',
      price: 7.50,
      imagePath: 'https://images.unsplash.com/photo-1511773885390-85a1a1e93b9e?auto=format&fit=crop&w=600&q=80',
      etaLabel: 'ETA 13 mins',
      tags: ['Fresh', 'Mixed'],
    ),
    const ThirtyMinuteItemModel(
      id: 11,
      name: 'Greek Yogurt (500g)',
      storeName: 'Dairy Direct',
      price: 5.99,
      imagePath: 'https://images.unsplash.com/photo-1488477181946-6428a0291777?auto=format&fit=crop&w=600&q=80',
      etaLabel: 'ETA 9 mins',
      tags: ['Healthy', 'Protein'],
    ),
    const ThirtyMinuteItemModel(
      id: 12,
      name: 'Fresh Strawberries (250g)',
      storeName: 'Fresh Fruits Co',
      price: 8.99,
      imagePath: 'https://images.unsplash.com/photo-1464965911861-746a04b4bca6?auto=format&fit=crop&w=600&q=80',
      etaLabel: 'ETA 17 mins',
      tags: ['Fresh', 'Sweet'],
    ),
  ];
}

class ThirtyMinuteOrderModel {
  final String orderNumber;
  final ThirtyMinuteItemModel item;
  final int statusIndex;
  final bool isCancelled;
  final DateTime createdAt;

  const ThirtyMinuteOrderModel({
    required this.orderNumber,
    required this.item,
    required this.statusIndex,
    required this.createdAt,
    this.isCancelled = false,
  });

  bool get isDelivered => statusIndex >= 4; // Delivered is index 4

  ThirtyMinuteOrderModel copyWith({
    int? statusIndex,
    bool? isCancelled,
  }) {
    return ThirtyMinuteOrderModel(
      orderNumber: orderNumber,
      item: item,
      statusIndex: statusIndex ?? this.statusIndex,
      createdAt: createdAt,
      isCancelled: isCancelled ?? this.isCancelled,
    );
  }
}

