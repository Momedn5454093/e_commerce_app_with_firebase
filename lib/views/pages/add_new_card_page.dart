import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../utilies/app_colors.dart';
import '../../view_models/payment_method/payment_method.dart';
import '../widgets/label_with_textField.dart';


class AddNewCardPage extends StatefulWidget {
  const AddNewCardPage({super.key});

  @override
  State<AddNewCardPage> createState() => _AddNewCartPageState();
}

class _AddNewCartPageState extends State<AddNewCardPage> {
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _cardHolderNameController =
      TextEditingController();
  final TextEditingController _expiryDateController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<PaymentMethodCubit>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Add New Card")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LabelWithTextField(
                  controller: _cardNumberController,
                  label: "Card Number",
                  hintText: "Enter Card Number",
                  prefixIcon: Icon(Icons.credit_card),
                ),
                const SizedBox(height: 16.0),
                LabelWithTextField(
                  controller: _cardHolderNameController,
                  label: "Card Holder Name",
                  hintText: "Enter Card Holder Name",
                ),
                const SizedBox(height: 16.0),
                LabelWithTextField(
                  controller: _expiryDateController,
                  label: "Expiry Date",
                  hintText: "MM/YY",
                  prefixIcon: const Icon(Icons.calendar_month),
                ),
                const SizedBox(height: 16.0),
                LabelWithTextField(
                  controller: _cvvController,
                  label: "CVV",
                  hintText: "Enter CVV",
                  prefixIcon: const Icon(Icons.lock),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: BlocConsumer<PaymentMethodCubit, PaymentMethodState>(
                    listenWhen: (previous, current) =>
                        current is PaymentMethodSuccess ||
                        current is PaymentMethodFailure,

                    listener: (context, state) {
                      if (state is PaymentMethodSuccess) {
                        Navigator.of(context).pop();
                      } else if (state is PaymentMethodFailure) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.error)),
                        );
                      }
                    },
                    bloc: cubit,
                    buildWhen: (previous, current) =>
                        current is PaymentMethodLoading ||
                        current is PaymentMethodSuccess ||
                        current is PaymentMethodFailure,
                    builder: (context, state) {
                      if (state is PaymentMethodLoading) {
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                          ),
                          onPressed: null,
                          child: const CircularProgressIndicator.adaptive(
                          ),
                        );
                      }
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                        ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            cubit.addNewCard(
                              _cardNumberController.text,
                              _cardHolderNameController.text,
                               _expiryDateController.text,
                              _cvvController.text,
                            );
                          }
                        },
                        child: Text(
                          "Add Card",
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.white,
                              ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
