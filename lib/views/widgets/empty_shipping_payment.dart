import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../utilies/app_colors.dart';
import '../../utilies/app_routes.dart';
import '../../view_models/checkout_cubit/checkout_cubit.dart';

class EmptyShippingAndPayment extends StatelessWidget {
  final String title;
  final bool isPayment;

  const EmptyShippingAndPayment({
    super.key,
    required this.title,
    required this.isPayment,
  });

  @override
  Widget build(BuildContext context) {
    final checkoutCubit = BlocProvider.of<CheckoutCubit>(context);
    return InkWell(
      onTap: () {
        if (isPayment){
        Navigator.pushNamed(context, AppRoutes.addNewCardRoute).then((value) {
            checkoutCubit.getCartItems();
          });
        }else
        {
          Navigator.pushNamed(context,AppRoutes.choseLocationRoute);
        }
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.grey4,
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 24.0),
          child: Column(
            children: [
              Icon(Icons.add, size: 32.0),
              const SizedBox(height: 8.0),
              Text(title, style: Theme.of(context).textTheme.labelLarge),
            ],
          ),
        ),
      ),
    );
  }
}
