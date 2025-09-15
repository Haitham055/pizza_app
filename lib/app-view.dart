import 'package:appetizers_repository/appetizers_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pizza_app/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:pizza_app/screens/auth/blocs/sign_in_bloc/sign_in_bloc.dart';
import 'package:pizza_app/screens/home/blocs/appetizers_bloc/get_appetizers_bloc_bloc.dart';
import 'package:pizza_app/screens/home/blocs/pizza_bloc/get_pizza_bloc_bloc.dart';
import 'package:pizza_app/screens/home/blocs/soft_drinks_bloc/get_soft_drinks_bloc_bloc.dart';
import 'package:pizza_app/screens/home/views/home_screen.dart';
import 'package:pizza_app/screens/auth/views/welcom_screen.dart';
import 'package:pizza_repository/pizza_repository.dart';
import 'package:soft_drinks_repository/soft_drinks_repository.dart';

class MyAppView extends StatelessWidget {
  const MyAppView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Pizza Delivery",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          surface: Colors.grey.shade100,
          onSurface: Colors.black,
          primary: Colors.blue,
          onPrimary: Colors.white,
        ),
      ),
      home: BlocBuilder<AuthenticationBloc, AuthenticationState>(
        builder: ((context, state) {
          if (state.status == AuthenticationStatus.authenticated) {
            return MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (context) => SignInBloc(
                    context.read<AuthenticationBloc>().userRepository,
                  ),
                ),
                BlocProvider(
                  create: (context) =>
                      GetPizzaBlocBloc(FirebasePizzaRepo())..add(GetPizza()),
                ),
                BlocProvider(
                  create: (context) =>
                      GetSoftDrinksBlocBloc(FirebaseSoftDrinksRepo())
                        ..add(GetSoftDrinks()),
                ),
                BlocProvider(
                  create: (context) =>
                      GetAppetizersBlocBloc(FirebaseAppetizersRepo())
                        ..add(GetAppetizers()),
                ),
              ],
              child: HomeScreen(),
            );
          } else {
            return WelcomScreen();
          }
        }),
      ),
    );
  }
}
