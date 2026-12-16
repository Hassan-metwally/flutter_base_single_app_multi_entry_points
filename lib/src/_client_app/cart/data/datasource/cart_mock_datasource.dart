import '../../../../../core/core.dart';
import '../../domain/usecases/update_cart_delivery_fees_usecase.dart';
import '../../domain/usecases/upsert_cart_item_usecase.dart';
import '../models/api_cart_item_model.dart';
import '../models/api_cart_model.dart';
import 'cart_datasource.dart';

// @Injectable(as: CartDatasource)
class CartMockDatasource extends CartDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  final List<ApiCartItemModel> _items = [
    const ApiCartItemModel(
      productId: 1,
      productName: 'Mock Product A',
      productImage: AttachmentEntity.empty(),
      cartQuantity: 2,
      availableQuantity: 20,
      price: '100',
    ),
    const ApiCartItemModel(
      productId: 2,
      productName: 'Mock Product B',
      productImage: AttachmentEntity.empty(),
      cartQuantity: 1,
      availableQuantity: 10,
      price: '50',
    ),
  ];

  String _deliveryPrice = '15';
  String _taxAmount = '7.5';

  ApiCartModel get _cart {
    final productsPrice = _items.fold<double>(0, (sum, item) => sum + (double.tryParse(item.price ?? '0') ?? 0));
    final delivery = double.tryParse(_deliveryPrice) ?? 0;
    final tax = double.tryParse(_taxAmount) ?? 0;
    return ApiCartModel(
      id: 1,
      items: List<ApiCartItemModel>.from(_items),
      productsPrice: productsPrice.toStringAsFixed(2),
      deliveryPrice: _deliveryPrice,
      taxAmount: _taxAmount,
      totalPrice: (productsPrice + delivery + tax).toStringAsFixed(2),
    );
  }

  @override
  Future<ApiCartModel> getCartItems(NoParams params) async {
    await Future<void>.delayed(_delay);
    return _cart;
  }

  @override
  Future<ApiCartModel> upsertCartItem(AddToCartParams params) async {
    await Future<void>.delayed(_delay);
    final index = _items.indexWhere((item) => item.productId == params.productId);
    if (index >= 0) {
      final existing = _items[index];
      final quantity = params.quantity ?? existing.cartQuantity ?? 1;
      final unitPrice = (double.tryParse(existing.price ?? '0') ?? 0) / (existing.cartQuantity ?? 1);
      _items[index] = ApiCartItemModel(
        productId: existing.productId,
        productName: existing.productName,
        productImage: existing.productImage,
        cartQuantity: quantity,
        availableQuantity: existing.availableQuantity,
        price: (unitPrice * quantity).toStringAsFixed(2),
      );
    } else {
      final quantity = params.quantity ?? 1;
      _items.add(
        ApiCartItemModel(
          productId: params.productId,
          productName: 'Mock Product ${params.productId}',
          productImage: const AttachmentEntity.empty(),
          cartQuantity: quantity,
          availableQuantity: 50,
          price: (25 * quantity).toStringAsFixed(2),
        ),
      );
    }
    return _cart;
  }

  @override
  Future<ApiCartModel> deleteItemFromCart(int itemId) async {
    await Future<void>.delayed(_delay);
    _items.removeWhere((item) => item.productId == itemId);
    return _cart;
  }

  @override
  Future<ApiCartModel> updateCartDeliveryFees(UpdateCartDeliveryFeesParams params) async {
    await Future<void>.delayed(_delay);
    _deliveryPrice = params.addressId > 0 ? '20' : '15';
    _taxAmount = '8';
    return _cart;
  }

  @override
  Future<String> checkoutCart(NoParams params) async {
    await Future<void>.delayed(_delay);
    _items.clear();
    return 'Checkout completed successfully';
  }
}
