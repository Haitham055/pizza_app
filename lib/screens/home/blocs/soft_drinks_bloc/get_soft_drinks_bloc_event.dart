part of 'get_soft_drinks_bloc_bloc.dart';

sealed class GetSoftDrinksBlocEvent extends Equatable {
  const GetSoftDrinksBlocEvent();

  @override
  List<Object> get props => [];
}

class GetSoftDrinks extends GetSoftDrinksBlocEvent {}
