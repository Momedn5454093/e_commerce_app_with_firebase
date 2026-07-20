import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../view_models/auth_cubit/auth_cubit.dart';
import '../view_models/chose_location/chose_location_cubit.dart';
import '../view_models/payment_method/payment_method.dart';
import '../view_models/product_details_cubit/product_details_cubit.dart';
import '../views/pages/add_new_card_page.dart';
import '../views/pages/checkout_page.dart';
import '../views/pages/chose_location_page.dart';
import '../views/pages/custom_bottom_nav_var.dart';
import '../views/pages/login_page.dart';
import '../views/pages/product_details_page.dart';
import '../views/pages/register_page.dart';
import 'app_routes.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.homeRoute:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const CustomBottomNavBar(),
        );
      case AppRoutes.loginRoute:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) =>
              BlocProvider(
                create: (context) => AuthCubit(),
                child: LoginPage(),
              ),
        );
      case AppRoutes.registerRoute:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) =>
              BlocProvider(
                create: (context) => AuthCubit(),

                child: RegisterPage(),
              ),
        );
      case AppRoutes.addNewCardRoute:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) =>
              BlocProvider(
                create: (context) => PaymentMethodCubit(),
                child: AddNewCardPage(),
              ),
        );
      case AppRoutes.productDetailsRoute:
        final String productId = settings.arguments as String;
        {}
        return MaterialPageRoute(
          settings: settings,
          builder: (_) =>
              BlocProvider(
                create: (context) {
                  final cubit = ProductDetailsCubit();
                  cubit.getProductDetails(productId);
                  return cubit;
                },
                child: ProductDetailsPage(productId: productId),
              ),
        );
      case AppRoutes.checkoutRoute:
        return MaterialPageRoute(
          builder: (BuildContext context) => const CheckoutPage(),
        );

      case AppRoutes.choseLocationRoute:
        return MaterialPageRoute(
          builder: (BuildContext context) =>
              BlocProvider(
                create: (context) {
                  final cubit = ChoseLocationCubit();
                  cubit.fetchLocations();

                  return cubit;
                },
                child: ChoseLocationPage(),
              ),
        );

      default:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) =>
          const Scaffold(body: Center(child: Text('Not Found'))),
        );
    }
  }
}
