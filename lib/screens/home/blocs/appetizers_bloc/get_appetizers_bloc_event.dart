part of 'get_appetizers_bloc_bloc.dart';

sealed class GetAppetizersBlocEvent extends Equatable {
  const GetAppetizersBlocEvent();

  @override
  List<Object> get props => [];
}

class GetAppetizers extends GetAppetizersBlocEvent {}
