import 'package:bloc/bloc.dart';
import 'package:ecommerce_c15_str/core/error/failures.dart';
import 'package:ecommerce_c15_str/features/main_layout/home/data/model/categories_response_model.dart';
import 'package:ecommerce_c15_str/features/main_layout/home/domain/usecases/get_all_categories_use_case.dart';
import 'package:injectable/injectable.dart';

part 'home_event.dart';

part 'home_state.dart';
@injectable
class HomeBloc extends Bloc<HomeEvents, HomeState> {
  GetAllCategoriesUseCase getAllCategoriesUseCase;

  HomeBloc(this.getAllCategoriesUseCase) : super(HomeState.initial()) {
    on<GetCategoriesEvent>((event, emit) async {
      emit(state.copyWith(categoriesRequestState: RequestState.loading));
      final result = await getAllCategoriesUseCase.call();

      result.fold(
        (l) => emit(
          state.copyWith(
            categoriesFailures: l,
            categoriesRequestState: RequestState.error,
          ),
        ),
        (r) => emit(
          state.copyWith(
            categoriesResponseModel: r,
            categoriesRequestState: RequestState.success,
          ),
        ),
      );
    });
  }
}
