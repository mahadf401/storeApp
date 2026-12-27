import 'package:phase_2_architecture/features/store/domain/models/product.dart';
class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });
}