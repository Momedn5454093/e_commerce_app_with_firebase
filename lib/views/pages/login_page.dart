import 'package:e_commerce_app/views/widgets/main_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../utilies/app_colors.dart';
import '../../utilies/app_routes.dart';
import '../../view_models/auth_cubit/auth_cubit.dart';
import '../widgets/label_with_textField.dart';
import '../widgets/social_media_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<AuthCubit>(context);
    return Scaffold(
      body: SafeArea(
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
                    "Account Page",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    "Please login with registered account",
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge!.copyWith(color: AppColors.grey),
                  ),
                  const SizedBox(height: 24.0),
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
                    listenWhen: (previous, current) => current is AuthDone||current is AuthError,
                    listener: (context, state) {
                      if (state is AuthDone) {
                        Navigator.pushNamed(context, AppRoutes.homeRoute);
                      }else if(state is AuthError)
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
                      return BlocConsumer<AuthCubit, AuthState>(
                        bloc: cubit,
                        listenWhen: (previous, current) => current is AuthDone,
                        listener: (context, state) {
                          if (state is AuthDone) {
                            Navigator.pushNamed(context, AppRoutes.homeRoute);
                          }
                        },
                        buildWhen: (previous, current) =>
                            current is AuthLoading ||
                            current is AuthError ||current is AuthDone,
                        builder: (context, state) {
                          if(state is AuthLoading)
                          {
                            return MainButton(
                              isLoading: true,
                              onTap: () async {
                                if (_formKey.currentState!.validate()) {
                                  await cubit.loginWithEmailAndPassword(
                                    _emailController.text,
                                    _passwordController.text,
                                  );
                                }
                              },
                            );
                          }
                          return MainButton(
                            text: "Login ",
                            onTap: () async {
                              if (_formKey.currentState!.validate()) {
                                await cubit.loginWithEmailAndPassword(
                                  _emailController.text,
                                  _passwordController.text,
                                );
                              }
                            },
                          );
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
                            Navigator.pushNamed(
                              context,
                              AppRoutes.registerRoute,
                            );
                          },
                          child: Text("Don't have and account? Register"),
                        ),
                        Text(
                          "Or using other method",
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(color: AppColors.grey),
                        ),
                        const SizedBox(height: 16.0),
                        SocialMediaButton(
                          text: "Continue with Google",
                          icon: Icons.g_mobiledata,
                          onTap: () {},
                        ),
                        const SizedBox(height: 16.0),
                        SocialMediaButton(
                          text: "Continue with Facebook",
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
    );
  }
}
