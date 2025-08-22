import 'package:fpdart/fpdart.dart';
import 'package:mini_mall_frontend/core/messages/errors/domain_error.dart';
import 'package:mini_mall_frontend/features/cart/domain/entities/cart_item.dart';
import 'package:mini_mall_frontend/features/cart/domain/repositories/cart_repository.dart';

class AddCartUsecase {
  final CartRepository cartRepository;

  AddCartUsecase(this.cartRepository);

  Future<Either<DomainError, CartItem>> call(
    String productId,
    String productName,
    double price,
    int? quality,
  ) async {
    return await cartRepository.add(productId, productName, price, quality);
  }
}
