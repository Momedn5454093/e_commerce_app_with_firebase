class PaymentCardModel {
  final String cardNumber;
  final String cardHolderName;
  final String expiryDate;
  final String cvv;
  final String id;
  final bool isChosen;


  PaymentCardModel({
    required this.cardNumber,
    required this.cardHolderName,
    required this.expiryDate,
    required this.cvv,
    required this.id,
    this.isChosen = false,
  });

  PaymentCardModel copyWith({
    String? cardNumber,
    String? cardHolderName,
    String? expiryDate,
    String? cvv,
    String? id,
    bool? isChosen,
  }) {
    return PaymentCardModel(
      cardNumber: cardNumber ?? this.cardNumber,
      cardHolderName: cardHolderName ?? this.cardHolderName,
      expiryDate: expiryDate ?? this.expiryDate,
      cvv: cvv ?? this.cvv,
      id: id ?? this.id,
      isChosen: isChosen ?? this.isChosen,
    );
  }
}

List<PaymentCardModel> dummyPaymentCards = [
  PaymentCardModel(
    cardNumber: '4242424242424242',
    cardHolderName: 'John Doe',
    expiryDate: '12/25',
    cvv: '123',
    id: '1',
  ),
  PaymentCardModel(
    cardNumber: '5555555555554444',
    cardHolderName: 'Jane Smith',
    expiryDate: '08/26',
    cvv: '456',
    id: '2',
  ),
  PaymentCardModel(
    cardNumber: '378282246310005',
    cardHolderName: 'Bob Johnson',
    expiryDate: '03/27',
    cvv: '789',
    id: '3',
  ),
  PaymentCardModel(
    cardNumber: '6011111111111117',
    cardHolderName: 'Alice Williams',
    expiryDate: '11/26',
    cvv: '321',
    id: '4',
  ),
];
