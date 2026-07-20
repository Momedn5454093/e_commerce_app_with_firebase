import 'package:e_commerce_app/views/widgets/main_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../utilies/app_routes.dart';
import '../../view_models/payment_method/payment_method.dart';

class PaymentMethodBottomSheet extends StatelessWidget {
  const PaymentMethodBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final paymentMethodCubit = BlocProvider.of<PaymentMethodCubit>(context);
    return SingleChildScrollView(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            top: 40.0,
            left: 8.0,
            right: 8.0,
            bottom: 8.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Payment Method",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16.0),
              BlocBuilder<PaymentMethodCubit, PaymentMethodState>(
                bloc: paymentMethodCubit,
                buildWhen: (previous, current) =>
                    current is FetchPaymentMethodsSuccess ||
                    current is FetchPaymentMethodsFailure ||
                    current is FetchingPaymentMethods,
                builder: (context, state) {
                  if (state is FetchingPaymentMethods) {
                    return Center(child: CircularProgressIndicator.adaptive());
                  } else if (state is FetchPaymentMethodsSuccess) {
                    final paymentCards = state.paymentCards;
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: paymentCards.length,
                      itemBuilder: (context, index) {
                        final paymentCard = paymentCards[index];
                        return Card(
                          elevation: 0,
                          child: ListTile(
                            onTap: () {
                              paymentMethodCubit.changePaymentMethod(
                                paymentCard.id,
                              );
                            },
                            leading: Icon(Icons.credit_card),
                            title: Text(paymentCards[index].cardNumber),
                            subtitle: Text(paymentCards[index].cardHolderName),
                            trailing:
                                BlocBuilder<
                                  PaymentMethodCubit,
                                  PaymentMethodState
                                >(
                                  bloc: paymentMethodCubit,
                                  buildWhen: (previous, current) =>
                                      current is PaymentMethodChosen,
                                  builder: (context, state) {
                                    if (state is PaymentMethodChosen) {
                                      final chosenPaymentMethod =
                                          state.chosenPayment;
                                      return Radio<String>(
                                        value: paymentCard.id,
                                        groupValue: chosenPaymentMethod.id,
                                        onChanged: (value) {
                                          paymentMethodCubit
                                              .changePaymentMethod(value!);
                                        },
                                      );
                                    } else {
                                      return Container();
                                    }
                                  },
                                ),
                          ),
                        );
                      },
                    );
                  } else if (state is FetchPaymentMethodsFailure) {
                    return Center(child: Text(state.error));
                  }
                  return Container();
                },
              ),
              const SizedBox(height: 8.0),
              InkWell(
                onTap: () {
                  Navigator.of(context).pushNamed(AppRoutes.addNewCardRoute);
                },
                child: Card(
                  elevation: 0,
                  child: ListTile(
                    leading: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey.shade300,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Icon(Icons.add),
                      ),
                    ),
                    title: Text("Add New Card"),
                  ),
                ),
              ),
              const SizedBox(height: 24.0),
              BlocConsumer<PaymentMethodCubit, PaymentMethodState>(
                listener: (BuildContext context, PaymentMethodState state) {if (state is ConfirmPaymentSuccess)
                {
                  Navigator.of(context).pop();
                }
                },
                listenWhen: (previous, current) =>
                    current is ConfirmPaymentSuccess ,
                bloc: paymentMethodCubit,
                buildWhen: (previous, current) =>
                    current is ConfirmPaymentSuccess ||
                    current is ConfirmPaymentFailure ||
                    current is ConfirmPaymentLoading,

                builder: (context, state) {
                  if (state is ConfirmPaymentLoading) {
                    return MainButton(
                      isLoading: true,
                      onTap:null
                    );
                  }
                  return MainButton(
                    text: "Confirm Payment",
                    onTap: () {
                      paymentMethodCubit.confirmPayment();
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
