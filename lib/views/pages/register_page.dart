import 'package:e_commerce_app/views/widgets/main_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../utilies/app_colors.dart';
import '../../utilies/app_routes.dart';
import '../../view_models/auth_cubit/auth_cubit.dart';
import '../widgets/label_with_textField.dart';
import '../widgets/social_media_button.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<AuthCubit>(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 50.0),
                    Text(
                      "Register Page",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16.0),
                    Text(
                      "start shopping with your account",
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge!.copyWith(color: AppColors.grey),
                    ),
                    const SizedBox(height: 24.0),
                    LabelWithTextField(
                      label: "Username",
                      hintText: "Enter your email",
                      controller: _usernameController,
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    LabelWithTextField(
                      label: "Email",
                      hintText: "Enter your email",
                      controller: _emailController,
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                    const SizedBox(height: 10.0),
                    LabelWithTextField(
                      suffixIcon: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.visibility_off_outlined),
                      ),
                      label: "Password",
                      obscureText: true,
                      controller: _passwordController,
                      prefixIcon: Icon(Icons.lock_outline),
                      hintText: "enter your password",
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text("forgot password"),
                      ),
                    ),
                    const SizedBox(height: 14.0),
                    BlocConsumer<AuthCubit, AuthState>(
                      bloc: cubit,
                      listenWhen: (previous, current) => current is AuthDone || current is AuthError,
                      listener: (context, state) {
                     if (state is AuthDone)
                     {
                       Navigator.pushNamed(context, AppRoutes.homeRoute);
                     }else if (state is AuthError)
                     {
                       ScaffoldMessenger.of(context).showSnackBar(
                         SnackBar(
                           content: Text(state.message),
                         ),
                       );
                     }
                      },
                      buildWhen: (previous, current) =>
                          current is AuthLoading ||
                          current is AuthError ||
                          current is AuthDone,
                      builder: (context, state) {
                        if (state is AuthLoading)
                        {
                          return MainButton(
                           isLoading: true,
                            onTap: () async {
                              if (_formKey.currentState!.validate()) {
                                await cubit.registerWithEmailAndPassword(
                                  _emailController.text,
                                  _passwordController.text,
                                );

                              }
                            },
                          );
                        }
                        return MainButton(
                          text: "create an account",
                          onTap: () async {
                            if (_formKey.currentState!.validate()) {
                              await cubit.registerWithEmailAndPassword(
                                _emailController.text,
                                _passwordController.text,
                              );

                            }
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 14.0),
                    Align(
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text(" You have and account? Login"),
                          ),
                          Text(
                            "Or using other method",
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(color: AppColors.grey),
                          ),
                          const SizedBox(height: 16.0),
                          SocialMediaButton(
                            text: "Sign up with Google",
                            icon: Icons.g_mobiledata,
                            onTap: () {},
                          ),
                          const SizedBox(height: 16.0),
                          SocialMediaButton(
                            text: "Sign up with Facebook",
                            icon: Icons.facebook,
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
