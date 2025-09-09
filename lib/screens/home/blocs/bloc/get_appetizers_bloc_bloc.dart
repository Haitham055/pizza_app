import 'package:appetizers_repository/appetizers_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
part 'get_appetizers_bloc_event.dart';
part 'get_appetizers_bloc_state.dart';

class GetAppetizersBlocBloc
    extends Bloc<GetAppetizersBlocEvent, GetAppetizersBlocState> {
  final AppetizersRepo _appetizersRepo;
  GetAppetizersBlocBloc(this._appetizersRepo)
    : super(GetAppetizersBlocInitial()) {
    on<GetAppetizersBlocEvent>((event, emit) async {
      emit(GetAppetizersBlocLoading());
      try {
        final appetizers = await _appetizersRepo.getAppetizers();
        emit(GetAppetizersBlocSuccess(appetizers));
      } catch (_) {
        emit(GetAppetizersBlocFailuer());
      }
    });
  }
}
