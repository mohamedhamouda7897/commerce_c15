part of 'home_bloc.dart';

class HomeState {
  final RequestState? categoriesRequestState;
  final RequestState? brandsRequestState;
  final CategoriesResponseModel? categoriesResponseModel;
  final Failures? categoriesFailures;

  HomeState({
    this.categoriesRequestState,
    this.brandsRequestState,
    this.categoriesResponseModel,
    this.categoriesFailures,
  });
factory HomeState.initial(){
  return HomeState(
    categoriesRequestState: RequestState.init,
    brandsRequestState: RequestState.init,
    categoriesResponseModel: null,
    categoriesFailures: null,
  );
}
  HomeState copyWith({
    RequestState? categoriesRequestState,
    RequestState? brandsRequestState,
    CategoriesResponseModel? categoriesResponseModel,
    Failures? categoriesFailures,
  }) {
    return HomeState(
      categoriesRequestState:
          categoriesRequestState ?? this.categoriesRequestState,
      brandsRequestState: brandsRequestState ?? this.brandsRequestState,
      categoriesResponseModel:
          categoriesResponseModel ?? this.categoriesResponseModel,
      categoriesFailures: categoriesFailures ?? this.categoriesFailures,
    );
  }
}

enum RequestState { init, success, error, loading }
