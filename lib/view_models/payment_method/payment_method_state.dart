part of 'payment_method.dart';


sealed class PaymentMethodState {}

final class PaymentMethodInitial extends PaymentMethodState {}
final class PaymentMethodLoading extends PaymentMethodState {}

final class PaymentMethodSuccess extends PaymentMethodState {}

final class PaymentMethodFailure extends PaymentMethodState {
  final String error;
  PaymentMethodFailure(this.error);
}
final class FetchingPaymentMethods extends PaymentMethodState {}
final class FetchPaymentMethodsSuccess extends PaymentMethodState {
  final List<PaymentCardModel> paymentCards;
  FetchPaymentMethodsSuccess(this.paymentCards);
}
final class FetchPaymentMethodsFailure extends PaymentMethodState {
  final String error;
  FetchPaymentMethodsFailure(this.error);
}
final class PaymentMethodChosen extends PaymentMethodState {
  final PaymentCardModel chosenPayment;
  PaymentMethodChosen(this.chosenPayment);
}
final class ConfirmPaymentLoading extends PaymentMethodState {}

final class ConfirmPaymentSuccess extends PaymentMethodState {}

final class ConfirmPaymentFailure extends PaymentMethodState {
  final String error;
  ConfirmPaymentFailure(this.error);
}