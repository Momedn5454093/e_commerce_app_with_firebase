import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dash/flutter_dash.dart';

import '../../utilies/app_colors.dart';
import '../../utilies/app_routes.dart';
import '../../view_models/cart_cubit/cart_cubit.dart';
import '../widgets/cart_item-widget.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = CartCubit();
        cubit.getCartItems();
        return cubit;
      },
      child: Builder(
        builder: (context) {
          final cubit = BlocProvider.of<CartCubit>(context);
          return BlocBuilder<CartCubit, CartState>(
            buildWhen: (previous, current) =>
                current is CartLoading ||
                current is CartLoaded ||
                current is CartError,
            bloc: BlocProvider.of<CartCubit>(context),
            builder: (context, state) {
              if (state is CartLoading) {
                return Center(child: CircularProgressIndicator.adaptive());
              } else if (state is CartLoaded) {
                final cartItems = state.cartItems;
                if (cartItems.isEmpty) {
                  return Center(child: Text("No items in cart"));
                }
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 16.0),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: cartItems.length,
                        itemBuilder: (BuildContext context, int index) {
                          {
                            final cartItem = cartItems[index];
                            return CartItemWidget(cartItem: cartItem);
                          }
                        },
                        separatorBuilder: (BuildContext context, int index) =>
                            Divider(color: AppColors.grey),
                      ),
                      Divider(color: AppColors.grey),
                      BlocBuilder<CartCubit, CartState>(
                        buildWhen: (previous, current) =>
                            current is SubTotalUpdated,
                        bloc: cubit,
                        builder: (context, subTotalState) {
                          if (subTotalState is SubTotalUpdated)
                          {
                            return Column(
                              children: [
                                totalAndSubtotalWidget(
                                  context,
                                  title: "subtotal",
                                  amount: subTotalState.subTotal,
                                ),
                                totalAndSubtotalWidget(
                                  context,
                                  title: "shipping",
                                  amount: 10,
                                ),
                                const SizedBox(height: 4.0),
                                Dash(
                                  dashColor: AppColors.grey3,
                                  length:
                                  MediaQuery.of(context).size.width - 32.0,
                                ),
                                const SizedBox(height: 4.0),
                                totalAndSubtotalWidget(
                                  context,
                                  title: "total amount",
                                  amount: subTotalState.subTotal + 10,
                                ),
                              ],
                            );
                          }
                            return Column(
                              children: [
                                totalAndSubtotalWidget(
                                  context,
                                  title: "subtotal",
                                  amount: state.subTotal,
                                ),
                                totalAndSubtotalWidget(
                                  context,
                                  title: "shipping",
                                amount: 10,
                              ),
                              const SizedBox(height: 4.0),
                              Dash(
                                dashColor: AppColors.grey3,
                                length:
                                    MediaQuery.of(context).size.width - 32.0,
                              ),
                              const SizedBox(height: 4.0),
                              totalAndSubtotalWidget(
                                context,
                                title: "total amount",
                                amount: state.subTotal + 10,
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 40.0),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: SizedBox(
                          width: double.infinity,
                          height: 60.0,
                          child: ElevatedButton(
                            onPressed:()=>Navigator.of(context, rootNavigator: true).pushNamed(AppRoutes.checkoutRoute),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).primaryColor,
                              foregroundColor: AppColors.white,
                            ),
                            child: Text(
                              "Checkout",
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.white,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              } else if (state is CartError) {
                return Center(child: Text(state.message));
              } else {
                return Center(child: Text("something went wrong"));
              }
            },
          );
        },
      ),
    );
  }
}

Widget totalAndSubtotalWidget(
  BuildContext context, {
  required String title,
  required double amount,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        Text(
          amount.toStringAsFixed(2),
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    ),
  );
}
