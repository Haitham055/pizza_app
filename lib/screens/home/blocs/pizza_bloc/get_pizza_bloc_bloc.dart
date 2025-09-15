import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:pizza_repository/pizza_repository.dart';

part 'get_pizza_bloc_event.dart';
part 'get_pizza_bloc_state.dart';

class GetPizzaBlocBloc extends Bloc<GetPizzaBlocEvent, GetPizzaBlocState> {
  final PizzaRepo _pizzaRepo;

  GetPizzaBlocBloc(this._pizzaRepo) : super(GetPizzaBlocInitial()) {
    on<GetPizza>((event, emit) async {
      emit(GetPizzaBlocLoading());
      try {
        List<Pizza> pizzas = await _pizzaRepo.getPizzas();
        emit(GetPizzaBlocSuccess(pizzas));
      } catch (e) {
        emit(GetPizzaBlocFailuer());
      }
    });
  }
}
