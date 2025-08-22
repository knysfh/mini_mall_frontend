import 'package:fpdart/fpdart.dart';
import 'package:mini_mall_frontend/core/messages/errors/domain_error.dart';
import 'package:mini_mall_frontend/features/cart/domain/entities/cart_item.dart';

abstract class CartRepository {
  Future<Either<DomainError, CartItem>> add(
    String productId,
    String productName,
    double price,
    int? quality,
  );
  Future<Either<DomainError, CartItem>> remove(
    String productId,
    String productName,
    double price,
    int? quality,
  );
}
