import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/models/payment_card_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/location_item_model.dart';
import '../../utilies/app_colors.dart';
import '../../utilies/app_routes.dart';
import '../../view_models/checkout_cubit/checkout_cubit.dart';
import '../../view_models/payment_method/payment_method.dart';
import '../widgets/checkout_headlines_item.dart';
import '../widgets/empty_shipping_payment.dart';
import '../widgets/payment_method_item.dart';
import '../widgets/payment_method_model_sheet.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  Widget _buildCheckoutItem(
    PaymentCardModel? chosenModel,
    BuildContext context,
  ) {
    if (chosenModel != null) {
      return PaymentMethodItem(
        paymentCard: chosenModel,
        onTap: () =>
            showModalBottomSheet(
              isScrollControlled: true,
              context: context,
              builder: (context) => SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                width: double.infinity,
                child: BlocProvider(
                  create: (context) {
                    final cubit = PaymentMethodCubit();
                    cubit.fetchPaymentMethods();
                    return cubit;
                  },
                  child: PaymentMethodBottomSheet(),
                ),
              ),
            ).then(
              (value) => BlocProvider.of<CheckoutCubit>(context).getCartItems(),
            ),
      );
    } else {
      return const EmptyShippingAndPayment(
        title: "Add Payment Method",
        isPayment: true,
      );
    }
  }

  Widget _buildShippingIem(
    LocationItemModel? chosenLocation,
    BuildContext context,
  ) {
    if (chosenLocation != null) {
      return Row(
        children: [
          CachedNetworkImage(
            imageUrl: chosenLocation.imgUrl!,
            height: 125,
            width: 125,
            fit: BoxFit.cover,
          ),
          const SizedBox(width: 16.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                chosenLocation.city,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 8.0),
              Text(
                "${chosenLocation.city} ${chosenLocation.country}",
                style: Theme.of(
                  context,
                ).textTheme.labelLarge!.copyWith(color: AppColors.grey),
              ),
            ],
          ),
        ],
      );
    } else {
      return EmptyShippingAndPayment(
        title: "Add Shipping Address",
        isPayment: false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = CheckoutCubit();
        cubit.getCartItems();
        return cubit;
      },
      child: Scaffold(
        appBar: AppBar(centerTitle: true, title: Text("Checkout Page")),
        body: Builder(
          builder: (context) {
            final cubit = BlocProvider.of<CheckoutCubit>(context);
            return BlocBuilder<CheckoutCubit, CheckoutState>(
              bloc: cubit,
              buildWhen: (previous, current) =>
                  current is CheckoutLoaded ||
                  current is CheckoutError ||
                  current is CheckoutLoading,
              builder: (context, state) {
                if (state is CheckoutLoading) {
                  return Center(child: CircularProgressIndicator.adaptive());
                } else if (state is CheckoutError) {
                  return Center(child: Text(state.message));
                } else if (state is CheckoutLoaded) {
                  final chosenPaymentCard = state.chosenPaymentCard;
                  final cartItems = state.cartItems;
                  final chosenLocation = state.chosenLocation;
                  return SafeArea(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          children: [
                            CheckoutHeadlinesItem(
                              title: "Address",
                              onTap: ()
                              {
                                Navigator.pushNamed(context, AppRoutes.choseLocationRoute).then((value) => cubit.getCartItems());
                              },
                            ),
                            const SizedBox(height: 16.0),
                            _buildShippingIem(chosenLocation, context),
                            const SizedBox(height: 16.0),
                            CheckoutHeadlinesItem(
                              title: "Products",
                              numOfProduct: state.numOfProducts,
                            ),
                            const SizedBox(height: 16.0),
                            ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: cartItems.length,
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                    return const Divider(color: AppColors.grey);
                                  },
                              itemBuilder: (BuildContext context, int index) {
                                final cartItem = cartItems[index];
                                return Row(
                                  children: [
                                    DecoratedBox(
                                      decoration: BoxDecoration(
                                        color: AppColors.grey2,
                                        borderRadius: BorderRadius.circular(
                                          16.0,
                                        ),
                                      ),
                                      child: CachedNetworkImage(
                                        imageUrl:
                                            cartItems[index].product.imgUrl,
                                        height: 125,
                                        width: 125,
                                      ),
                                    ),
                                    const SizedBox(width: 16.0),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            cartItem.product.name,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.titleMedium,
                                          ),
                                          const SizedBox(height: 8.0),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text.rich(
                                                TextSpan(
                                                  text: "Size: ",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelLarge
                                                      ?.copyWith(
                                                        color: AppColors.grey,
                                                      ),

                                                  children: [
                                                    TextSpan(
                                                      text: cartItem.size.name,
                                                      style: Theme.of(
                                                        context,
                                                      ).textTheme.labelSmall,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Text(
                                                '\$${cartItem.totalPrice.toStringAsFixed(1)}',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .headlineSmall
                                                    ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 16.0),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 16.0),
                            const CheckoutHeadlinesItem(
                              title: "Payment Method",
                            ),
                            const SizedBox(height: 16.0),
                            _buildCheckoutItem(chosenPaymentCard, context),
                            const Divider(color: AppColors.grey),
                            const SizedBox(height: 16.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Total Amount",
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(color: AppColors.grey),
                                ),
                                Text(
                                  "\$${state.totalAmount.toStringAsFixed(1)}",
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                              ],
                            ),
                            const SizedBox(height: 40.0),
                            SizedBox(
                              width: double.infinity,
                              height: 60.0,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Theme.of(
                                    context,
                                  ).primaryColor,
                                  foregroundColor: AppColors.white,
                                ),
                                child: Text(
                                  "Proceed to Buy",
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.white,
                                      ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                } else {
                  return const Center(child: Text("Something went wrong"));
                }
              },
            );
          },
        ),
      ),
    );
  }
}
