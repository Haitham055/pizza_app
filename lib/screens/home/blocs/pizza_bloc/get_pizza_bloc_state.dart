part of 'get_pizza_bloc_bloc.dart';

sealed class GetPizzaBlocState extends Equatable {
  const GetPizzaBlocState();

  @override
  List<Object> get props => [];
}

final class GetPizzaBlocInitial extends GetPizzaBlocState {}

final class GetPizzaBlocFailuer extends GetPizzaBlocState {}

final class GetPizzaBlocLoading extends GetPizzaBlocState {}

final class GetPizzaBlocSuccess extends GetPizzaBlocState {
  final List<Pizza> pizzas;

  const GetPizzaBlocSuccess(this.pizzas);

  @override
  List<Object> get props => [pizzas];
}
