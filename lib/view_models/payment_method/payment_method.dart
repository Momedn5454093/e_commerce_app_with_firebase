
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/payment_card_model.dart';

part 'payment_method_state.dart';


class PaymentMethodCubit extends Cubit<PaymentMethodState> {
  PaymentMethodCubit() : super(PaymentMethodInitial());
  String selectedIdPayment = dummyPaymentCards.first.id;

  void addNewCard(String cardNumber, String cardHolderName, String expiryDate, String cvv)
  {
    emit(PaymentMethodLoading());
    final newCard = PaymentCardModel(
      cardNumber: cardNumber,
      cardHolderName: cardHolderName,
      expiryDate: expiryDate,
      cvv: cvv,
      id: DateTime.now().toIso8601String(),
    );
    Future.delayed(const Duration(seconds: 1), () {
      dummyPaymentCards.add(newCard);
      emit(PaymentMethodSuccess());
    });
  }
  void fetchPaymentMethods() {
    final chosenPaymentMethod = dummyPaymentCards.firstWhere((paymentCard) => paymentCard.isChosen == true,orElse: () => dummyPaymentCards.first);
    emit(FetchingPaymentMethods());
    emit(PaymentMethodChosen(chosenPaymentMethod ));
    Future.delayed(const Duration(seconds: 1), () {
      if (dummyPaymentCards.isNotEmpty) {
        emit(FetchPaymentMethodsSuccess(dummyPaymentCards));
      } else {
        emit(FetchPaymentMethodsFailure("No payment methods found"));
      }
    });
  }
  void changePaymentMethod(String id ) {
selectedIdPayment = id;

var tempChosenPaymentMethod = dummyPaymentCards.firstWhere((element) => element.id == selectedIdPayment);
emit(PaymentMethodChosen(tempChosenPaymentMethod));



  }
  void confirmPayment(  )
  {
    Future.delayed(const Duration(seconds: 1), ()
    {
      emit(ConfirmPaymentLoading());
      var chosenPaymentMethod = dummyPaymentCards.firstWhere((element) => element.id == selectedIdPayment);
      var previousPaymentMethod = dummyPaymentCards.firstWhere((element) => element.isChosen == true,orElse:()=> dummyPaymentCards.first);
      previousPaymentMethod = previousPaymentMethod.copyWith(isChosen: false);
     final previousIndex = dummyPaymentCards.indexWhere((paymentCard) => paymentCard.id == previousPaymentMethod.id);
     final chosenIndex = dummyPaymentCards.indexWhere((paymentCard) => paymentCard.id == chosenPaymentMethod.id);
     dummyPaymentCards[previousIndex] = previousPaymentMethod;
     dummyPaymentCards[chosenIndex] = chosenPaymentMethod;
      chosenPaymentMethod =chosenPaymentMethod.copyWith(isChosen: true);
      emit(PaymentMethodChosen(chosenPaymentMethod));
      emit(ConfirmPaymentSuccess());
    });

  }
}
