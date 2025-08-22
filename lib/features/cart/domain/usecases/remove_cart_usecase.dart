import 'package:fpdart/fpdart.dart';
import 'package:mini_mall_frontend/core/messages/errors/domain_error.dart';
import 'package:mini_mall_frontend/features/cart/domain/entities/cart_item.dart';
import 'package:mini_mall_frontend/features/cart/domain/repositories/cart_repository.dart';

class RemoveCartUsecase {
  final CartRepository cartRepository;

  RemoveCartUsecase(this.cartRepository);

  Future<Either<DomainError, CartItem>> call(
    String productId,
    String productName,
    double price,
    int? quality,
  ) async {
    return await cartRepository.remove(productId, productName, price, quality);
  }
}
