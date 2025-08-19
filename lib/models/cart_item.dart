import 'package:equatable/equatable.dart';
import 'package:responsive_online_shopping_uil/models/product.dart';

class CartItem extends Equatable {
  final Product product;
  int? quantity;
  CartItem({required this.product, this.quantity = 1});

  @override
  // TODO: implement props
  List<Object?> get props => [product, quantity];
}
