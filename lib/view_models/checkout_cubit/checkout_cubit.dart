import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/add_to_cart_model.dart';
import '../../models/location_item_model.dart';
import '../../models/payment_card_model.dart';

part 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit() : super(CheckoutInitial());

  void getCartItems() async {
    emit(CheckoutLoading());
    final cartItems = dummyCartItems;
    final subTotal = cartItems.fold<double>(
      0,
      (sum, item) => sum + (item.product.price * item.quantity),
    );
    final numOfProducts = cartItems.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );
    final PaymentCardModel chosenPaymentCard = dummyPaymentCards.firstWhere(
      (paymentCard) => paymentCard.isChosen == true, orElse: () => dummyPaymentCards.first,
    );
    final LocationItemModel chosenLocation = dummyLocations.firstWhere(
      (location) => location.isChosen == true, orElse: () => dummyLocations.first,
    );

    emit(
      CheckoutLoaded(
        cartItems: cartItems,
        totalAmount: subTotal + 10,
        numOfProducts: numOfProducts,
        chosenPaymentCard: chosenPaymentCard,
        chosenLocation: chosenLocation,
      ),
    );
  }
}
