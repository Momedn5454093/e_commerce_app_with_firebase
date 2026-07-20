import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/add_to_cart_model.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());
  int quantity = 1;

  void getCartItems() async {
    emit(CartLoading());
    emit(CartLoaded(cartItems: dummyCartItems, subTotal: _subTotal));
  }

  void incrementCounter(String productId, [int? initialValue]) {
    if (initialValue != null) {
      quantity = initialValue;
    }
    quantity++;
    final index = dummyCartItems.indexWhere((item) => item.product.id == productId);
      dummyCartItems[index] = dummyCartItems[index].copyWith(quantity: quantity);
    emit(QuantityCounterLoaded(value: quantity, productId: productId));
    emit(SubTotalUpdated( _subTotal));
  }

  void decrementCounter(String productId, [int? initialValue]) {
    if (initialValue != null) {
      quantity = initialValue;
    }
    quantity--;
    final index = dummyCartItems.indexWhere((item) => item.product.id == productId);
    dummyCartItems[index] = dummyCartItems[index].copyWith(quantity: quantity);

    emit(QuantityCounterLoaded(value: quantity, productId: productId));
    emit(SubTotalUpdated( _subTotal));
  }
 double get _subTotal => dummyCartItems.fold(0, (sum, item) => sum + item.totalPrice);

}
