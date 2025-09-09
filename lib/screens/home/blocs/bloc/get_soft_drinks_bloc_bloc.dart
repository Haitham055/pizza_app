import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:soft_drinks_repository/soft_drinks_repository.dart';

part 'get_soft_drinks_bloc_event.dart';
part 'get_soft_drinks_bloc_state.dart';

class GetSoftDrinksBlocBloc
    extends Bloc<GetSoftDrinksBlocEvent, GetSoftDrinksBlocState> {
  final SoftDrinksRepo _softDrinksRepo;
  GetSoftDrinksBlocBloc(this._softDrinksRepo)
    : super(GetSoftDrinksBlocInitial()) {
    on<GetSoftDrinksBlocEvent>((event, emit) async {
      emit(GetSoftDrinksBlocLoading());
      try {
        List<SoftDrinks> softdrinks = await _softDrinksRepo.getSoftDrinks();
        emit(GetSoftDrinksBlocSuccess(softdrinks));
      } catch (e) {
        emit(GetSoftDrinksBlocFailuer());
      }
    });
  }
}
