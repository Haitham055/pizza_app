part of 'get_pizza_bloc_bloc.dart';

sealed class GetPizzaBlocEvent extends Equatable {
  const GetPizzaBlocEvent();

  @override
  List<Object> get props => [];
}

class GetPizza extends GetPizzaBlocEvent {}
