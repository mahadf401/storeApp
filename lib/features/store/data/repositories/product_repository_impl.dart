import '../../domain/models/product.dart';
import '../../domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  @override
  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(seconds: 2));

    return [
      Product(
        id: '1',
        name: 'Wireless Headphones',
        description: 'High-quality noise-canceling headphones.',
        price: 199.99,
        imageUrl: 'https://images.pexels.com/photos/3394650/pexels-photo-3394650.jpeg',
      ),
      Product(
        id: '2',
        name: 'Smart Watch',
        description: 'Track your fitness and receive notifications.',
        price: 149.50,
        imageUrl: 'https://images.pexels.com/photos/13007642/pexels-photo-13007642.jpeg',
      ),
      Product(
        id: '3',
        name: 'Gaming Mouse',
        description: 'Ergonomic RGB gaming mouse with 10k DPI.',
        price: 59.99,
        imageUrl: 'https://via.placeholder.com/150',
      ),
      Product(
        id: '4',
        name: 'Mechanical Keyboard',
        description: 'Tactile blue switches with customizable RGB.',
        price: 120.00,
        imageUrl: 'https://via.placeholder.com/150',
      ),
    ];
  }
}