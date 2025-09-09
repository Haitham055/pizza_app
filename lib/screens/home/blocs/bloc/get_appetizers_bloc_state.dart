part of 'get_appetizers_bloc_bloc.dart';

sealed class GetAppetizersBlocState extends Equatable {
  const GetAppetizersBlocState();

  @override
  List<Object> get props => [];
}

final class GetAppetizersBlocInitial extends GetAppetizersBlocState {}

final class GetAppetizersBlocFailuer extends GetAppetizersBlocState {}

final class GetAppetizersBlocLoading extends GetAppetizersBlocState {}

final class GetAppetizersBlocSuccess extends GetAppetizersBlocState {
  final List<Appetizers> appetizers;

  const GetAppetizersBlocSuccess(this.appetizers);

  @override
  List<Object> get props => [appetizers];
}
