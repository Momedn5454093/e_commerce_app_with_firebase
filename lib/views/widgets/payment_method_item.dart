import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../models/payment_card_model.dart';
import '../../utilies/app_colors.dart';
class PaymentMethodItem extends StatelessWidget {
  final VoidCallback? onTap;
  final PaymentCardModel paymentCard;
  const PaymentMethodItem({super.key, required this.paymentCard, required this.onTap});


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(color: AppColors.grey),
        ),
        child: ListTile(
          leading: CachedNetworkImage(
            imageUrl: 'https://via.placeholder.com/40x40',
            height: 40,
            width: 40,
          ),
          title: Text(paymentCard.cardHolderName),
          subtitle: Text(paymentCard.cardNumber),
          trailing: Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}
