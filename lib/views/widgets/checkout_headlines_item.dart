import 'package:flutter/material.dart';

class CheckoutHeadlinesItem extends StatelessWidget {
  final String title;
  final int? numOfProduct;
  final VoidCallback? onTap;

  const CheckoutHeadlinesItem(
      {super.key, required this.title, this.numOfProduct,  this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            if (numOfProduct != null)
              Text(
                '($numOfProduct)',
                style: Theme.of(context).textTheme.titleMedium,
              ),
          ],
        ),
        if (onTap != null)
        TextButton(
        onPressed: onTap,
        child: Text("Edit"),
      ),
      ],
    );
  }
}