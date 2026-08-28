class Product {
  final String id;
  final String name;
  final String type;
  final double price;
  final double rating;
  final String imageEmoji;
  int quantity;

  Product({
    required this.id,
    required this.name,
    required this.type,
    required this.price,
    required this.rating,
    required this.imageEmoji,
    this.quantity = 1,
  });
}

class CartItem {
  final Product product;
  int qty;
  CartItem({required this.product, this.qty = 1});
}

class Order {
  final String id;
  final String date;
  final double total;
  final String status;
  Order({required this.id, required this.date, required this.total, required this.status});
}

class ReturnRequest {
  final String orderId;
  final String reason;
  final String description;
  final String status;
  ReturnRequest({required this.orderId, required this.reason, required this.description, required this.status});
}

// Shared mock data
class MockData {
  static List<Product> products = [
    Product(id: 'p1', name: 'Spiro Rider', type: 'Electric Motorcycle', price: 4500000, rating: 4.6, imageEmoji: '🏍️'),
    Product(id: 'p2', name: 'Spiro X1', type: 'Electric Motorcycle', price: 5300000, rating: 4.7, imageEmoji: '🏍️'),
    Product(id: 'p3', name: 'Spiro Cargo', type: 'Electric Tricycle', price: 8000000, rating: 4.5, imageEmoji: '🛺'),
    Product(id: 'p4', name: 'Battery 72V 20Ah', type: 'Lithium Battery', price: 800000, rating: 4.8, imageEmoji: '🔋'),
  ];

  static List<Order> orders = [
    Order(id: 'SP12345', date: '10 May 2024', total: 5350000, status: 'Processing'),
    Order(id: 'SP12344', date: '08 May 2024', total: 4500000, status: 'Dispatched'),
    Order(id: 'SP12343', date: '01 May 2024', total: 800000, status: 'Delivered'),
  ];
}
