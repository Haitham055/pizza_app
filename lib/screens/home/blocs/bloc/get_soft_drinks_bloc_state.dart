part of 'get_soft_drinks_bloc_bloc.dart';

sealed class GetSoftDrinksBlocState extends Equatable {
  const GetSoftDrinksBlocState();

  @override
  List<Object> get props => [];
}

final class GetSoftDrinksBlocInitial extends GetSoftDrinksBlocState {}

final class GetSoftDrinksBlocFailuer extends GetSoftDrinksBlocState {}

final class GetSoftDrinksBlocLoading extends GetSoftDrinksBlocState {}

final class GetSoftDrinksBlocSuccess extends GetSoftDrinksBlocState {
  final List<SoftDrinks> softdrinks;

  const GetSoftDrinksBlocSuccess(this.softdrinks);

  @override
  List<Object> get props => [softdrinks];
}
