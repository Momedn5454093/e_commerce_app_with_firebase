part of 'cart_cubit.dart';


sealed class CartState
{
  const CartState();
}

final class CartInitial extends CartState {}
final class CartLoading extends CartState {}
final class CartLoaded extends CartState {
  final List<AddToCartModel> cartItems;
  final double subTotal;

 const CartLoaded({required this.cartItems, required this.subTotal});
}
final class CartError extends CartState {
  final String message;

  CartError(this.message);
}
final class QuantityCounterLoaded extends CartState {
  final String productId;
  final int value;

  QuantityCounterLoaded({required this.productId, required this.value});
}
final class SubTotalUpdated extends CartState
{
  final double subTotal;
  const SubTotalUpdated(this.subTotal);

}